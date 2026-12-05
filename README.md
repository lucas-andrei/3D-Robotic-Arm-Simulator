# 3D-Robotic-Arm-Simulator
A MATLAB-based 3D robotic arm simulator featuring inverse kinematics, joint constraints and graphical animation
3D Robotic Arm Simulator

Features
Interactive GUI for specifying target X, Y, and Z coordinates.
Inverse kinematics for a 3-joint robotic manipulator.
Joint angle validation against predefined limits.
Selection of valid inverse kinematics configurations based on joint movement.
Homogeneous transformation matrices for calculating link positions and orientations.
3D visualization and animation of robotic arm movement.
Technologies
MATLAB
Inverse Kinematics
Homogeneous Transformation Matrices
3D Visualization
Robotics
How It Works

The user specifies a target position through the graphical interface. The inverse kinematics algorithm calculates valid joint configurations while respecting predefined joint limits. The selected configuration is then used to animate the robotic arm in a 3D coordinate system.

Project Structure
text
3D-Robotic-Arm-Simulator/
│
├── RobotGUI.m
├── ikP3.m
├── animatiep3.m
└── README.md


Note: The inverse kinematics and animation functions can also be implemented as local functions within RobotGUI.m.
<img width="1616" height="931" alt="image" src="https://github.com/user-attachments/assets/bd701bf0-ef1e-4d47-afd3-2b26a4b2be4e" />
