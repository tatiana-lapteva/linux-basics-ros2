#! /usr/bin/bash

# include the functions library
source /home/user/ros2_ws/src/robot_functions.bash

# robot statistics

# this is an infinite while loop - use ctrl+c to break
echo "Running Robot Statistics with Bash Script..."
echo "Press Ctrl+C to Terminate..."

# main while loop for naive obstacle avoider
echo "~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~"
while :
do
  # print distance covered since start
  echo "distance: $(get_odom_distance) meters"
  # print current direction of robot
  echo "direction: $(get_odom_direction)"
  # print odom position x, y, z
  echo "position x: $(get_odom_position_x)"
  echo "position y: $(get_odom_position_y)"
  echo "position z: $(get_odom_position_z)"
  # print odom orientation r, p, y
  echo "orientation roll:  $(get_odom_orientation_r)"
  echo "orientation pitch: $(get_odom_orientation_p)"
  echo "orientation yaw:   $(get_odom_orientation_y)"
  # print imu angular velocity x, y, z
#   echo "imu ang vel x: $(get_imu_angular_velocity_x)"
#   echo "imu ang vel y: $(get_imu_angular_velocity_y)"
#   echo "imu ang vel z: $(get_imu_angular_velocity_z)"
  # print imu linear acceleration x, y, z
#   echo "imu lin acc x: $(get_imu_linear_acceleration_x)"
#   echo "imu lin acc y: $(get_imu_linear_acceleration_y)"
#   echo "imu lin acc z: $(get_imu_linear_acceleration_z)"

  # print a divider line to show iteration is complete
  echo "~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~"
done

# End of Code