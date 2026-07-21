### Linux Basics for Robotics — Real Robot Project

A ROS2 capstone project from The Construct's **Linux for Robotics** course (https://www.theconstruct.ai/). 

**Features**

- Linux and Bash fundamentals
- ROS 2 setup and command-line tools
- **TurtleBot3** Gazebo simulation
- Robot control and obstacle avoidance


#### Run

- Terminal 1 - Launch Gazebo

```bash
source ~/simulation_ws/install/setup.bash
ros2 launch turtlebot3_gazebo main_turtlebot3_lab.launch.xml
```

- Terminal 2 - Start the robot interface

```bash
cd ~/ros2_ws/src/linux_basics_project/linux_basics_project/
./robot_interface.py     
```
Wait until "READY !!!" is displayed.


- Terminal 3+ - Autonomous scripts

Separate terminal for each script

```bash
cd ~/ros2_ws/src/linux_basics_project/linux_basics_project/

./simple_patrol_sim.bash

# or
./obstacle_avoider.bash

# or
./robot_statistics.bash
```

#### Notes

Detail instructions and assignments are available in notebook_ws/default.ipynb.
