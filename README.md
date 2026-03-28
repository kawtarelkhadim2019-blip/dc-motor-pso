# Optimization-Based PID Tuning for DC Motor using Particle Swarm Optimization (PSO)
## Overview
This project demonstrates the use of Particle Swarm Optimization (PSO) to automatically tune a PID controller for a DC motor speed control system. The goal is to achieve fast, accurate, and stable motor response while minimizing overshoot and settling time.

PID controllers are widely used in industry, but selecting optimal gain parameters (Kp, Ki, Kd) is often challenging. This project formulates PID tuning as a constrained nonlinear optimization problem and solves it using PSO, a population-based metaheuristic algorithm inspired by swarm intelligence.

## The project includes:

DC motor modeling
PID controller design
PSO optimization algorithm
Simulation results showing improvement in motor performance
Features
Automatic PID tuning: Avoids manual and trial-and-error tuning methods.
Metaheuristic optimization: PSO handles nonlinear, nonconvex optimization efficiently.
Performance improvement: Demonstrated with ITAE (Integral of Time-weighted Absolute Error) metric.
Simulation-ready: Includes MATLAB code for reproducing all results.
## Results
Open-loop response: fast response but with a steady-state error
PID tuned manually: Improved tracking but still some overshoot
PSO-optimized PID: Fast settling, minimal overshoot, minimal steady-state error

## Figures:

Step response comparisons
ITAE cost reduction over iterations

## Future Work
Experimental validation on a physical DC motor