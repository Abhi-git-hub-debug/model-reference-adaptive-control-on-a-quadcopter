# Introduction

This project focuses on the design and implementation of a model-reference adaptive control (MRAC) system for a quadcopter. The aim is to develop a learning-type controller capable of adapting in real time to ensure that the quadcopter’s dynamics track a predeЙned reference model, even in the presence of modelling uncertainties or external disturbances. 

The performance of the MRAC controller will be evaluated by comparing the quadcopter’s actual response to the reference model under various test conditions in simulation using MATLAB/Simulink. The project aims to demonstrate the potential of adaptive control to improve stability, robustness, and tracking performance in underactuated aerial systems such as quadcopters, particularly when accurate plant models are not available. 

# Software

All simulation were conducted using MATLAB/Simulink R2024b (Version 24.2.0.2923080) on a Windows 11 platform. 

The simulation leveraged the following toolboxes:
• Simulink (version 24.2) - for dynamic system modelling and simulation
• Control System Toolbox (version 24.2) - for control system analysis and design
• Aerospace Toolbox (version 24.2) - for aerospace specific modeling components. 

This software selection follows established practices in aerospace control research, where MATLAB/Simulink is widely adapted for flight control system development and validation.

# Solver configuration

The simulation employed a fixed-step solver with the following parameters:
• Solver type: ode4 (Runge-Kutta)
• Fixed-step size: 0.001 seconds (1ms)
• Tasking mode: Auto
• Number of consecutive min step size violations: 1

The Runge-Kutta (4th order) method was selected for its balance between computational efficiency and numerical accuracy, particularly important for capturing the fast dynamics of quadcopter attitude control. The 1 ms time step ensures adequate temporal resolution to capture the system’s bandwidth of approximately 6.4 rad/s (1.02 Hz) while maintaining real-time feasibility for future hardware-in-the-loop testing.

# Usage

Clone this repository or download as a ZIP file and extract. In MATLAB, navigate to the root folder to add all the helper functions to path. Run `analyze_simulink_performance.m` to analyze the performance of a particular model. 

To specify the model, change the filename (`PID_model`,`model` or `model_disturbance`) under the simulation:
```
    % Run simulation
    fprintf('Running simulation...\n');
    sim('PID_model');
```

See the below directory structure for more details regarding the purpose of each file.

# Directory Structure

## Simulink
```
PID_model.slx                      : PID baseline model
model.slx                          : MRAC baseline model
model_disturbance.slx              : MRAC model with disturbance
```
## MATLAB
```
analyze_simulink_performance.m     : analyzes data from Simulink models to generate graphs with performance metrics
analyze_performance.m              : calculates standard and robustness metrics 
calculate_performance_metrics.m    : timing, error and control effort metrics
display_metrics_table.m            : formats and prints table of metrics
performance_helper_functions.m     : general helper function iterations
plot_performance_with_metrics.m    : generates plots from analyzed data
```


