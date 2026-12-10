# ENR 251 – Model Bridge Design and Structural Analysis

**Monroe Community College | Engineering Statics | Fall 2026**

![Completed Bridge](Bridgepics/cantilever.png)

## Overview

This project focuses on the design, construction, and structural analysis of a model bridge using the principles of engineering statics.

Our team selected a Pratt truss configuration to investigate load distribution, support reactions, internal member forces, and structural stability.

This repository serves as a collaborative workspace for documenting our design process, engineering calculations, MATLAB implementations, construction progress, and experimental results.

## 1. Project Objectives

- Design and construct a model bridge using a Pratt truss configuration.
- Apply the principles of static equilibrium to a physical structure.
- Calculate support reactions and internal member forces.
- Identify members subjected to tension and compression.
- Utilize MATLAB to automate structural calculations.
- Investigate the structural behavior of the bridge under different loading conditions.
- Compare theoretical predictions with experimental results.

## 2. Bridge Design

### Pratt Bridge Configuration

Our team selected the Pratt truss configuration because of its structural arrangement and ability to distribute loads through interconnected triangular members.

Under typical downward loading, the diagonal members primarily experience tension, while the vertical members primarily experience compression.

![Original Bridge Design](Bridgepics/prattbridge.png)

*Figure 1: Original Pratt truss bridge design.*

### Design Specifications

| Parameter | Value |
|---|---|
| Bridge type | Pratt truss |
| Bridge length | 0.72m |
| Bridge width | 0.18m |
| Bridge height | 0.18m |
| Construction material | TBD |
| Number of joints | TBD |
| Number of members | TBD |
| Bridge mass | TBD |
| Maximum supported load | TBD 

## 3. Theoretical Analysis

### Free-Body Diagram


![Free Body Diagram](Bridgepics/FBD2.png)

*Figure 2: Free-body diagram showing applied loads and support reactions.*

The structural analysis is based on the three equations of static equilibrium:

$$
\sum F_x=0
$$

$$
\sum F_y=0
$$

$$
\sum M=0
$$

### Support Reactions

The equations of equilibrium are used to determine the reaction forces acting at the bridge supports.

### Method of Joints

The method of joints is used to calculate the internal axial forces acting on individual truss members.

At each joint:

$$
\sum F_x=0,\qquad \sum F_y=0
$$

The sign convention used for the member forces is:

- Positive force: Tension.
- Negative force: Compression.
- Zero force: Zero-force member.

![Member Force Calculations](Bridgepics/2Dpratt.png)

*Figure 3: Analytical calculations of internal member forces.*

## 4. MATLAB Implementation

MATLAB is used to assist with structural analysis and automate calculations associated with determining the forces acting on individual bridge members.

The equilibrium equations can be represented as a system of linear equations:

$$
A\mathbf{F}=\mathbf{b}
$$

where:

- $A$ is the coefficient matrix.
- $\mathbf{F}$ is the vector of unknown member forces and support reactions.
- $\mathbf{b}$ is the vector of known external force terms.

The system can be solved using the MATLAB backslash operator:

```matlab
F = A\b;
```

```matlab

% ENR 251 Prince, Steve & Kendil 
% Pratt Truss Bridge Theoretical Analysis
clear; clc;

m = 1.0;       
g = 9.81;      
L = 0.20;      
h = 0.20;      

W = m*g;
P = W/2;              
theta = atan2(h,L);   

Ax = 0;
Ay = P/2;
Iy = P/2;

FAB = -Ay/sin(theta);
FAH = -FAB*cos(theta);

FBH = 0;
FHG = FAH;


FBG = -FAB;
FBC = FAB*cos(theta) - FBG*cos(theta);


FDF = 0; % zero force member

fprintf('Theoretical Member Forces:\n');
fprintf('Force1 = %.3f N\n', FAB);
fprintf('Force2 = %.3f N\n', FBC);
fprintf('Frce3 = %.3f N\n', FBG);
fprintf('Force4 = %.3f N\n', FDF);


```

*Figure 4: MATLAB implementation of the structural equilibrium equations.*

## 5. Bridge Simulation

An additional computational simulation is proposed to investigate the structural response of the bridge under various loading conditions.

The intended simulation features include:

- Graphical representation of the bridge geometry.
- Adjustable applied load magnitude and location.
- Calculation of internal member forces.
- Color-coded visualization of tension and compression.
- Graphical analysis of force distribution.
- Estimation of potential structural failure based on material and member strength.


*Figure 5: Computational visualization of the bridge structure.*


*Figure 6: Graphical analysis of the bridge under applied loading.*

## 6. Bridge Construction

The construction process involves transforming our theoretical bridge design into a physical model while considering material properties, structural stability, joint connections, and construction limitations.
## 7. Experimental Testing

The physical bridge will be subjected to loading to evaluate its structural performance and determine its maximum load-bearing capacity.


*Figure 10: Experimental load testing of the bridge.*

### Experimental Results

| Measurement | Result |
|---|---|
| Bridge mass | 5kg |
| Maximum supported load | 10kg |
| Failure location | Support legs |
| Failure mechanism | TBD |
| Load-to-weight ratio | TBD |

### Theoretical and Experimental Comparison

The experimental results will be compared with theoretical predictions to evaluate the accuracy of the structural analysis and investigate possible sources of discrepancy.

## 8. Conclusion and Reflection

This project provides an opportunity for our team to apply engineering statics to a practical structural design problem.

Through theoretical calculations, MATLAB programming, physical construction, and experimental testing, we aim to develop a better understanding of structural mechanics, engineering design, computational analysis, and collaborative problem-solving.

A final reflection will be added following the completion of experimental testing.
![Poster](Bridgepics/poster.png)
## 9. Project Contributors

This project is a collaborative effort completed by three engineering students.

| Steve Sheffer | [GitHub](https://github.com/ssheffer1)  |
| Kendil Bain |[GitHub]|
| Prince Tuyisingize | [GitHub](https://github.com/ptuyisingize@student.monroecc)
