# Linux Basics for Robotics — Real Robot Project

A ROS2 capstone project from The Construct's **Linux for Robotics** course. It applies Linux/bash scripting skills to control a mobile robot — first in a **TurtleBot3** Gazebo simulation, then remotely on a real **FastBot** robot hosted in a physical lab in Barcelona, Spain.

## What this project does

Using only ROS2 CLI tools (`ros2 param get/set`) wrapped in bash functions, the robot is driven and monitored without writing any control code in Python/C++ — the point of the exercise is Linux/bash proficiency, not robotics algorithms.

The project is split into three parts:

1. **Get to know the robot and the lab** — launch the simulation and the real robot lab, drive the robot manually with `teleop_twist_keyboard`, and observe sensor data in RViz.
2. **Create programs to control the robot** — build the `linux_basics_project` ROS2 (ament_python) package and a `robot_functions.bash` library of getter/setter functions that read/write robot parameters (velocity, laser scan ranges, odometry) exposed by the `robot_interface` node.
3. **Implement basic robot algorithms** — using `robot_functions.bash`, implement:
   - `obstacle_avoider.bash` — a naive reactive obstacle-avoidance loop based on the front/front-left/front-right laser ranges.
   - `robot_statistics.bash` — a live readout of distance travelled, position, and orientation.

Every task is validated first in simulation, then repeated against the real robot.

## Repository layout

```
.
├── ros2_ws/                     Main workspace — all project work happens here
│   └── src/
│       ├── linux_basics_project/    ROS2 package (ament_python)
│       │   └── linux_basics_project/
│       │       ├── robot_interface.py       Provided node exposing robot params (do not modify)
│       │       ├── simple_patrol_sim.bash   Part 2: simple patrol (simulation)
│       │       ├── simple_patrol_real.bash  Part 2: simple patrol (real robot)
│       │       └── obstacle_avoider.bash    Part 3: naive obstacle avoidance
│       │       └── robot_statistics.bash    Part 3: live robot statistics
│       └── robot_functions.bash     Getter/setter bash function library
├── simulation_ws/               TurtleBot3 / FastBot simulation packages (provided, not edited)
├── notebook_ws/                 Jupyter notebook with the full project instructions + assets
└── webpage_ws/                  Rosject web workspace
```

- `ros2_ws` — the only workspace you actually work in.
- `simulation_ws` — Gazebo simulation assets for TurtleBot3 and the FastBot real-robot bringup; not modified as part of the exercise.
- `notebook_ws/default.ipynb` — the full illustrated instructions this project follows (open it for the complete walkthrough, screenshots, and animations).

## Running the simulation

```bash
source ~/simulation_ws/install/setup.bash
ros2 launch turtlebot3_gazebo main_turtlebot3_lab.launch.xml
```

Then, in separate terminals:

```bash
# Robot interface node (wait for "READY !!!")
./ros2_ws/src/linux_basics_project/linux_basics_project/robot_interface.py

# Drive manually
ros2 run teleop_twist_keyboard teleop_twist_keyboard

# Or run one of the autonomous scripts
./ros2_ws/src/linux_basics_project/linux_basics_project/simple_patrol_sim.bash
./ros2_ws/src/linux_basics_project/linux_basics_project/obstacle_avoider.bash
./ros2_ws/src/linux_basics_project/linux_basics_project/robot_statistics.bash
```

## Running on the real robot

After booking a session in the FastBot real-robot lab and connecting to it:

```bash
source ~/simulation_ws/install/setup.bash
ros2 launch fastbot_realrobot main_fastbot_lab.launch.xml
```

Then launch `robot_interface.py`, followed by `simple_patrol_real.bash`, `obstacle_avoider.bash`, or `robot_statistics.bash` as needed — the same scripts work against the real robot since they only talk to ROS2 parameters on `/robot_interface`.

## Robot interface parameters

`robot_interface.py` exposes ROS2 parameters read/written via `ros2 param get/set /robot_interface <param>`, wrapped by getter/setter functions in `robot_functions.bash`:

- **Velocity:** `cmd_vel_linear`, `cmd_vel_angular` (get/set)
- **Laser scan:** `scan_angle_min/max/increment`, `scan_range_min/max`, `scan_ranges_count`, `scan_ranges_array`, per-direction ray indices/ranges (`back`, `left`, `right`, `front`, `front_left`, `front_right`), plus `scan_ray_index`/`scan_ray_range` for querying an arbitrary ray
- **Odometry:** `odom_position_x/y/z`, `odom_orientation_r/p/y`, `odom_distance`, `odom_direction`

## Notes

- `robot_interface.py` is provided and must not be modified.
- The obstacle avoider is intentionally *naive* — it's a demonstration of bash-based robot control, not an optimized navigation algorithm.
- Full course instructions, screenshots, and reference animations live in [`notebook_ws/default.ipynb`](notebook_ws/default.ipynb).
