# Chemical Engineering Mathematical Modelling in MATLAB

**Author:** Abdalla Yusuf  
**Discipline:** B.Sc. Chemical Engineering — Üsküdar University (2026)  

This repository contains three MATLAB scripts modelling transient chemical engineering systems and thermodynamic property correlations. Each script includes high-contrast publication-grade plotting and formatted Command Window outputs.

---

## Repository Contents

| Script | Engineering System | Numerical / Analytical Method |
| :--- | :--- | :--- |
| `Q1_Unsteady_CSTR_Mass_Energy_Balance.m` | Unsteady-State CSTR Blending (Mass & Energy Balances) | Symbolic ODE solution (`dsolve`) |
| `Q2_Adiabatic_Batch_Reactor_Kinetics.m` | Adiabatic Exothermic Batch Reactor ($\text{A} \rightarrow \text{B} + 0.5\,\text{C}$) | Runge–Kutta numerical integration (`ode45`) |
| `Q3_Vapor_Pressure_2_Methyl_2_Pentanethiol.m` | Vapor Pressure of 2-Methyl-2-pentanethiol ($P_v$ vs. $T$) | Vectorized 4th-order polynomial evaluation |

---

## Case Study Summaries

### 1. Unsteady-State CSTR Mass & Energy Balance
**File:** `Q1_Unsteady_CSTR_Mass_Energy_Balance.m`

Models a perfectly mixed stirred tank initially containing $V_0 = 40\text{ m}^3$ of aqueous $\text{NaOH}$ solution ($x_0 = 0.1\text{ kg/m}^3$, $T_0 = 30^\circ\text{C}$). At $t = 0\text{ h}$, two inlet streams ($9\text{ m}^3/\text{h}$ at $65^\circ\text{C}$ with $0.45\text{ kg/m}^3$ $\text{NaOH}$, and $1.5\text{ m}^3/\text{h}$ pure water at $80^\circ\text{C}$) and one outlet stream ($4\text{ m}^3/\text{h}$) open simultaneously while exchanging heat with the surroundings ($U = 35\text{ J/(s}\cdot\text{m}^2\cdot^\circ\text{C)}$, $A = 70\text{ m}^2$, $T_{\text{env}} = 20^\circ\text{C}$).

**Governing Conservation Equations:**
$$\frac{dV}{dt} = 6.5\text{ m}^3/\text{h}$$
$$\frac{dx}{dt} = \frac{4.05 - 10x}{V}\text{ kg/(m}^3\cdot\text{h)}$$
$$\frac{dT}{dt} = \frac{747.16 - 12.608T}{V}\text{ }^\circ\text{C/h}$$

**Implementation:** Uses MATLAB's Symbolic Math Toolbox (`dsolve`) to obtain exact analytical expressions for $V(t)$, $x(t)$, and $T(t)$ over $t \in [0, 10]\text{ h}$ and plots each state variable on an independent vertical scale.

---

### 2. Adiabatic Exothermic Batch Reactor Kinetics
**File:** `Q2_Adiabatic_Batch_Reactor_Kinetics.m`

Models a constant-volume, perfectly mixed adiabatic batch reactor carrying out an irreversible exothermic reaction:
$$\text{A} \xrightarrow{k(T)} \text{B} + 0.5\,\text{C}$$

Starting from $C_{A,0} = 600\text{ mol/m}^3$, $C_{B,0} = C_{C,0} = 0\text{ mol/m}^3$, and $T_0 = 430\text{ K}$ ($\rho = 750\text{ kg/m}^3$, $c_p = 1800\text{ J/(kg}\cdot\text{K)}$, $-\Delta H_{\text{rxn}} = 110{,}000\text{ J/mol}$, $E_a = 35{,}000\text{ J/mol}$), the coupled system of differential equations is governed by Arrhenius kinetics:

$$k(T) = k_0 \exp\left(-\frac{E_a}{RT}\right)$$
$$\frac{dC_A}{dt} = -k C_A, \qquad \frac{dC_B}{dt} = k C_A, \qquad \frac{dC_C}{dt} = 0.5\,k C_A$$
$$\frac{dT}{dt} = \frac{(-\Delta H_{\text{rxn}})\,k C_A}{\rho c_p}$$

**Implementation:** Solves the nonlinear coupled ODE system using `ode45` (`RelTol = 1e-8`, `AbsTol = 1e-10`) across $t \in [0, 0.3]\text{ min}$ and generates transient concentration and temperature profiles.

---

### 3. Vapor Pressure Correlation of 2-Methyl-2-pentanethiol
**File:** `Q3_Vapor_Pressure_2_Methyl_2_Pentanethiol.m`

Evaluates the vapor pressure $P_v$ ($\text{mmHg}$) of 2-Methyl-2-pentanethiol across the valid temperature range of $60^\circ\text{C}$ to $160^\circ\text{C}$ using a 4th-order empirical polynomial correlation:

$$P_v(T) = 1.827\times 10^{-6}\,T^4 + 1.352\times 10^{-4}\,T^3 - 0.004317\,T^2 + 1.05128\,T - 14.817$$

**Implementation:** Computes discrete values at $10^\circ\text{C}$ intervals alongside a continuous curve, marks the standard atmospheric pressure threshold ($760\text{ mmHg}$), and prints a formatted summary table in the Command Window.

---

## Requirements & Execution

- **Software:** MATLAB R2020a or newer (compatible with MATLAB R2025b light/dark themes)
- **Toolboxes:** Symbolic Math Toolbox (required for `Q1_Unsteady_CSTR_Mass_Energy_Balance.m` only)
- **Run:** Open any `.m` file in MATLAB and press **Run** (`F5`).

---

## Copyright & Usage

Copyright &copy; 2026 **Abdalla Yusuf**. All rights reserved.  
Shared publicly as part of a professional chemical engineering portfolio for academic and recruiter review.
