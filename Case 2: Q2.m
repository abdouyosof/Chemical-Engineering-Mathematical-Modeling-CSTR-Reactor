% Author: Abdalla Yusuf | Copyright (c) 2026
% Adiabatic Exothermic Batch Reactor — Coupled Kinetics & Energy Balance (ode45)

function Q2
% Kinetic and thermophysical parameters
k0    = 1366666;   % Pre-exponential factor
Ea    = 35000;     % Activation energy (J/mol)
R     = 8.314;     % Universal gas constant (J/(molK))
dH    = 110000;    % Exothermic heat of reaction (-Delta H_rxn, J/mol)
rho   = 750;       % Fluid density (kg/m^3)
Cp    = 1800;      % Specific heat capacity (J/(kgK))

% Simulation time span and initial conditions: [CA0; CB0; CC0; T0]
tspan = [0 0.3];
y0    = [600; 0; 0; 430];

% Tighter ODE tolerances for smooth curves during the rapid initial transient
opts = odeset('RelTol', 1e-8, 'AbsTol', 1e-10);
[t, y] = ode45(@(t, y) odefun(t, y, k0, Ea, R, dH, rho, Cp), tspan, y0, opts);

CA = y(:, 1);
CB = y(:, 2);
CC = y(:, 3);
T  = y(:, 4);

% Create figure and force light publication styling (prevents R2025b dark-mode clashes)
fig = figure('Color', 'w', 'Name', 'Batch Reactor Analysis', 'Position', [150, 120, 820, 620]);
try
    theme(fig, 'light');
catch
    % Fallback for MATLAB versions prior to R2025a
end

% --- Subplot 1: Species Concentrations vs. Time ---
ax1 = subplot(2, 1, 1);
plot(ax1, t, CA, '-', 'Color', [0.00, 0.45, 0.74], 'LineWidth', 2.3); hold(ax1, 'on');
plot(ax1, t, CB, '-', 'Color', [0.85, 0.20, 0.15], 'LineWidth', 2.3);
plot(ax1, t, CC, '-', 'Color', [0.13, 0.55, 0.13], 'LineWidth', 2.3);
hold(ax1, 'off');

title(ax1, 'Concentrations vs. Time', 'Color', 'k', 'FontSize', 13, 'FontWeight', 'bold');
xlabel(ax1, 'Time (min)', 'Color', 'k', 'FontSize', 11, 'FontWeight', 'bold');
ylabel(ax1, 'Concentration (mol/m^3)', 'Color', 'k', 'FontSize', 11, 'FontWeight', 'bold');
ylim(ax1, [0 660]);   % Extra headroom so C_B = 600 does not touch the top border
xlim(ax1, [0 0.3]);

lgd = legend(ax1, 'C_A (Reactant)', 'C_B (Product B)', 'C_C (Product C)', 'Location', 'east');
set(lgd, 'Color', 'w', 'TextColor', 'k', 'EdgeColor', [0.7 0.7 0.7], 'FontSize', 10);
set(ax1, 'Color', 'w', 'XColor', 'k', 'YColor', 'k', 'GridColor', [0.82 0.82 0.82], ...
    'GridAlpha', 0.85, 'LineWidth', 1.1, 'FontSize', 10.5, 'Box', 'on');
grid(ax1, 'on');

% --- Subplot 2: Reactor Temperature vs. Time ---
ax2 = subplot(2, 1, 2);
plot(ax2, t, T, '-', 'Color', [0.75, 0.15, 0.15], 'LineWidth', 2.3);

title(ax2, 'Temperature vs. Time', 'Color', 'k', 'FontSize', 13, 'FontWeight', 'bold');
xlabel(ax2, 'Time (min)', 'Color', 'k', 'FontSize', 11, 'FontWeight', 'bold');
ylabel(ax2, 'Temperature (K)', 'Color', 'k', 'FontSize', 11, 'FontWeight', 'bold');
ylim(ax2, [425 486]); % Extra headroom so T = 478.89 K is clearly visible
xlim(ax2, [0 0.3]);

set(ax2, 'Color', 'w', 'XColor', 'k', 'YColor', 'k', 'GridColor', [0.82 0.82 0.82], ...
    'GridAlpha', 0.85, 'LineWidth', 1.1, 'FontSize', 10.5, 'Box', 'on');
grid(ax2, 'on');

% Print final steady-state values to Command Window
fprintf('\n--- Final Results ---\n');
fprintf('Final Temperature: %.2f K\n', T(end));
fprintf('Final CA: %.4f mol/m^3\n', CA(end));
fprintf('Final CB: %.2f mol/m^3\n', CB(end));
fprintf('Final CC: %.2f mol/m^3\n', CC(end));



end

function dydt = odefun(~, y, k0, Ea, R, dH, rho, cp)
CA = y(1);
T  = y(4);

% Arrhenius rate constant
k = k0 * exp(-Ea / (R * T));

% Coupled material and adiabatic energy balances
dCAdt = -k * CA;
dCBdt =  k * CA;
dCCdt =  0.5 * k * CA;
dTdt  = (dH * k * CA) / (rho * cp);

dydt = [dCAdt; dCBdt; dCCdt; dTdt];



end
