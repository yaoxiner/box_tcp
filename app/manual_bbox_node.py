"""Publish a fixed image rectangle with each RGB frame's timestamp for ROS1 demo tests."""

import argparse
import os

from ros_infer import COLOR_TOPIC, configure_ros_address, stamped_polygon_from_bbox
from segment import parse_bbox


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--bbox", required=True, type=parse_bbox, help="Target x0,y0,x1,y1 in RGB pixels")
    parser.add_argument("--color-topic", default=os.environ.get("BOX_COLOR_TOPIC", COLOR_TOPIC))
    parser.add_argument("--bbox-topic", default="/box_tcp/target_bbox_stamped")
    parser.add_argument("--max-frames", type=int, default=0)
    args = parser.parse_args()
    if args.max_frames < 0:
        parser.error("max-frames must be nonnegative")

    configure_ros_address()
    import rospy
    from geometry_msgs.msg import PolygonStamped
    from sensor_msgs.msg import Image

    rospy.init_node("box_manual_bbox", anonymous=True, disable_signals=True)
    publisher = rospy.Publisher(args.bbox_topic, PolygonStamped, queue_size=1)
    published = 0

    def on_color(message):
        nonlocal published
        x0, y0, x1, y1 = args.bbox
        if not (0 <= x0 < x1 <= message.width and 0 <= y0 < y1 <= message.height):
            rospy.logerr("Manual target box is outside the RGB image")
            rospy.signal_shutdown("invalid bbox")
            return
        publisher.publish(stamped_polygon_from_bbox(message.header, args.bbox))
        published += 1
        if args.max_frames and published >= args.max_frames:
            rospy.signal_shutdown("max-frames reached")

    subscriber = rospy.Subscriber(args.color_topic, Image, on_color,
                                  queue_size=1, buff_size=2 ** 24)
    print(f"Manual bbox: {args.bbox} -> {args.bbox_topic}", flush=True)
    rospy.spin()
    subscriber.unregister()


if __name__ == "__main__":
    main()
