"""Download the two FoundationPose inference checkpoints via a China mirror.

Large files are fetched in parallel HTTP ranges so interrupted downloads resume.
"""

from concurrent.futures import ThreadPoolExecutor, as_completed
import os
from pathlib import Path
import shutil
from urllib.request import Request, urlopen


BASE = os.environ.get(
    "WEIGHTS_MIRROR",
    "https://hf-mirror.net/gpue/foundationpose-weights/resolve/main",
).rstrip("/")
ROOT = Path(__file__).resolve().parent / "weights"
RUNS = ("2023-10-28-18-33-37", "2024-01-11-20-02-45")
CHUNK_SIZE = 4 * 1024 * 1024


def fetch_range(url, start, end, target):
    if target.exists() and target.stat().st_size == end - start + 1:
        return
    request = Request(url, headers={"Range": f"bytes={start}-{end}"})
    for attempt in range(3):
        try:
            with urlopen(request, timeout=60) as response:
                if response.status != 206:
                    raise RuntimeError(f"Range request returned HTTP {response.status}")
                data = response.read()
            if len(data) != end - start + 1:
                raise RuntimeError(f"Expected {end - start + 1} bytes; received {len(data)}")
            temporary = target.with_suffix(".partial")
            temporary.write_bytes(data)
            temporary.replace(target)
            return
        except Exception:
            if attempt == 2:
                raise


def download(relative):
    url = f"{BASE}/{relative}"
    output = ROOT / relative
    output.parent.mkdir(parents=True, exist_ok=True)
    with urlopen(Request(url, method="HEAD"), timeout=30) as response:
        size = int(response.headers["Content-Length"])
    if output.exists() and output.stat().st_size == size:
        print(f"Already present: {relative}", flush=True)
        return
    parts = ROOT / ".parts" / relative
    parts.mkdir(parents=True, exist_ok=True)
    ranges = [(i, min(i + CHUNK_SIZE, size) - 1) for i in range(0, size, CHUNK_SIZE)]
    print(f"Downloading {relative}: {size / 1e6:.1f} MB in {len(ranges)} parts", flush=True)
    with ThreadPoolExecutor(max_workers=8) as pool:
        futures = [pool.submit(fetch_range, url, start, end, parts / f"{index:04d}")
                   for index, (start, end) in enumerate(ranges)]
        for future in as_completed(futures):
            future.result()
    temporary = output.with_suffix(output.suffix + ".new")
    with temporary.open("wb") as assembled:
        for index in range(len(ranges)):
            with (parts / f"{index:04d}").open("rb") as source:
                shutil.copyfileobj(source, assembled)
    if temporary.stat().st_size != size:
        raise RuntimeError(f"Unexpected assembled size for {relative}")
    temporary.replace(output)
    shutil.rmtree(parts)
    print(f"Saved {output}", flush=True)


if __name__ == "__main__":
    for run in RUNS:
        for name in ("config.yml", "model_best.pth"):
            download(f"{run}/{name}")
