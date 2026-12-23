# Chemical Engineering Mathematical Modelling in MATLAB

**Author:** Abdalla Yusuf  
**Discipline:** B.Sc. Chemical Engineering — Üsküdar University (2026)

This repository contains three MATLAB scripts modelling transient chemical engineering systems and thermodynamic property correlations. Each script includes independent-axis plotting, formatted Command Window verification tables, and consistent units matching the companion Excel finite-difference workbooks.

## Repository Contents

| Script | Engineering System | Numerical / Analytical Method |
| :--- | :--- | :--- |
| `Q1_Unsteady_CSTR_Mass_Energy_Balance.m` | Unsteady-State CSTR Blending (Mass & Energy Balances) | Symbolic ODE solution (`dsolve`) |
| `Q2_Adiabatic_Batch_Reactor_Kinetics.m` | Adiabatic Exothermic Batch Reactor ($A \rightarrow B + 0.5\,C$) | Runge–Kutta integration (`ode45`) |
| `Q3_Vapor_Pressure_2_Methyl_2_Pentanethiol.m` | Vapor Pressure of 2-Methyl-2-pentanethiol ($P_v$ vs. $T$) | Vectorized 4th-order polynomial evaluation |

## Case Study Summaries

### 1. Unsteady-State CSTR Mass & Energy Balance
**File:** `Q1_Unsteady_CSTR_Mass_Energy_Balance.m`

Models a perfectly mixed liquid tank initially containing $V_0 = 40\ \text{m}^3$ of aqueous NaOH solution ($x_0 = 0.1\ \text{kg/m}^3$, $T_0 = 30\ ^\circ\text{C}$). Two inlet streams ($9.0\ \text{m}^3/\text{h}$ at $65\ ^\circ\text{C}$ with $0.45\ \text{kg/m}^3$ NaOH, and $1.5\ \text{m}^3/\text{h}$ pure water at $80\ ^\circ\text{C}$) and one outlet stream ($4.0\ \text{m}^3/\text{h}$) operate simultaneously with convective heat exchange ($U = 35\ \text{J/(s}\cdot\text{m}^2\cdot{}^\circ\text{C)}$, $A = 70\ \text{m}^2$, $T_{\text{env}} = 20\ ^\circ\text{C}$).

$$\frac{dV}{dt} = 6.5\ \text{m}^3/\text{h}, \qquad \frac{dx}{dt} = \frac{4.05 - 10.5x}{V}\ \text{kg/(m}^3\cdot\text{h)}, \qquad \frac{dT}{dt} = \frac{747.16 - 12.608T}{V}\ ^\circ\text{C/h}$$

### 2. Adiabatic Exothermic Batch Reactor Kinetics
**File:** `Q2_Adiabatic_Batch_Reactor_Kinetics.m`

Models a constant-volume, perfectly mixed adiabatic batch reactor carrying out the irreversible exothermic reaction $A \rightarrow B + 0.5\,C$ from $C_{A,0} = 600\ \text{mol/m}^3$, $C_{B,0} = C_{C,0} = 0$, and $T_0 = 430\ \text{K}$ ($k_0 = 1{,}366{,}666\ \text{min}^{-1}$, $E_a = 35{,}000\ \text{J/mol}$, $\Delta H_{\text{rxn}} = -110{,}000\ \text{J/mol}$, $\rho = 750\ \text{kg/m}^3$, $c_p = 1{,}800\ \text{J/(kg}\cdot\text{K)}$) over $t \in [0, 0.30]\ \text{min}$.

$$k(T) = k_0 \exp\!\left(-\frac{E_a}{RT}\right)$$
$$\frac{dC_A}{dt} = -kC_A, \qquad \frac{dC_B}{dt} = kC_A, \qquad \frac{dC_C}{dt} = 0.5\,kC_A, \qquad \frac{dT}{dt} = \frac{(-\Delta H_{\text{rxn}})kC_A}{\rho c_p}$$

### 3. Vapor Pressure Correlation of 2-Methyl-2-pentanethiol
**File:** `Q3_Vapor_Pressure_2_Methyl_2_Pentanethiol.m`

Evaluates $P_v$ (mmHg) across $60\ ^\circ\text{C}$ to $160\ ^\circ\text{C}$ using a 4th-order empirical polynomial, marks the $760\ \text{mmHg}$ normal boiling point ($125.04\ ^\circ\text{C}$), and prints a formatted summary table.

$$P_v(T) = 1.827 \times 10^{-6} T^4 + 1.352 \times 10^{-4} T^3 - 0.004317 T^2 + 1.05128 T - 14.817$$

## Requirements & Execution
* **Software:** MATLAB R2024a or newer
* **Toolboxes:** Symbolic Math Toolbox (required for `Q1_Unsteady_CSTR_Mass_Energy_Balance.m` only)
* **Run:** Open any `.m` file in MATLAB and press **Run**

## Copyright & Usage
Copyright © 2026 Abdalla Yusuf. All rights reserved. Shared publicly as part of a chemical engineering portfolio for academic and recruiter review.