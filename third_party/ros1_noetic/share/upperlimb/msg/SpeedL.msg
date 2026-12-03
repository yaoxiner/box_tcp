float64[] tcp_speed    # 目标末端速度，末端平动速度[m/s]，末端转动角速度[rad/s]
float64 acc            # 最大加速度     [m/s^2]
int8 arm_type          # 机器人身体部位 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg Add on 1.4.0+



# vx1, vy1, vz1, vrx1, vry1, vrz1
# vx2, vy2, vz2, vrx2, vry2, vrz2
# vx1, vy1, vz1, vrx1, vry1, vrz1, vx2, vy2, vz2, vrx2, vry2, vrz2