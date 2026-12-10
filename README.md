# LQR-Based Control and Thrust Allocation for a Free-Flying Space Robot

## 1. Project Overview

This project focuses on the modeling, control, and simulation of a free-flying space robot using Linear Quadratic Regulator (LQR) control.

The main objective is to move the robot from an initial position and orientation to a desired target pose while maintaining stability and minimizing control effort.

The system is modeled in MATLAB using state-space equations, and thruster allocation is implemented to convert the controller's desired force and torque into physically feasible thruster commands.

## 2. Objectives

- Develop a mathematical dynamic model of a free-flying space robot.
- Formulate the robot dynamics in state-space representation.
- Design an LQR controller for position and orientation regulation.
- Implement thrust allocation using the pseudoinverse method.
- Apply null-space optimization to obtain non-negative thruster commands.
- Evaluate controller performance under different initial conditions.

## 3. Methodology

### A. Dynamic Modeling
- Developed a 2D planar free-flying robot model with three degrees of freedom: X-position, Y-position, and orientation (θ).
- Considered coupled translational and rotational dynamics.
- Formulated the system using state-space representation.

### B. LQR Controller
- Designed an LQR controller to calculate the required control force and torque (wrench).
- Used Q and R weighting matrices to balance tracking accuracy and control effort.
- Tuned Q and R to study their effects on system performance.

### C. Thrust Allocation
- Converted the desired force and torque into individual thruster commands.
- Used the pseudoinverse of the actuation matrix to calculate the initial thrust distribution.
- Applied null-space optimization to adjust thruster values while maintaining the required net force and torque.
- Enforced non-negative thrust constraints and individual thruster limits.

### D. Monte Carlo Simulation
- Conducted 1,000 simulation trials with different initial conditions.
- Evaluated position error, settling time, and control effort.
- Analyzed mean, median, standard deviation, and worst-case performance.

## 4. Tools and Technologies

- MATLAB
- Linear Quadratic Regulator (LQR)
- State-Space Modeling
- Pseudoinverse
- Null-Space Optimization
- Monte Carlo Simulation
- Statistical Analysis and Data Visualization

## 5. Key Outcomes

- Developed an LQR-based pose regulation framework.
- Implemented a thrust allocation approach considering physical thruster constraints.
- Evaluated controller robustness across 1,000 different simulation trials.
- Analyzed the relationship between tracking performance and control effort.

## 6. Project Structure

Update this section according to your actual MATLAB files.

```text
LQR-Space-Robot/
│
├── README.md
├── main.m
├── dynamics.m
├── lqr_controller.m
├── thrust_allocation.m
├── monte_carlo.m
├── results/
│   ├── trajectory_plots/
│   └── performance_analysis/
│
└── figures/
```

## 7. How to Run

1. Download or clone this repository.
2. Open the project folder in MATLAB.
3. Add the project folder and its subfolders to the MATLAB path.
4. Run the main MATLAB script.

```matlab
free_flying_robot_simulation
```

Note: Update the script names and execution instructions according to the actual implementation.

## 8. Future Improvements

- Implement more advanced constrained thrust allocation methods.
- Investigate robustness under model uncertainties.
- Extend the planar model to three-dimensional space.
- Compare LQR performance with other control strategies.
