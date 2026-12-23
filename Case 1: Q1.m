% Author: Abdalla Yusuf | Copyright (c) 2026
% Unsteady-State CSTR Blending — Analytical Mass & Energy Balance (dsolve)

function Q1
% Define symbolic time variable and state functions
syms V(t) x(t) T(t)

% Governing conservation ODEs:
%   1) Overall mass balance (constant density)
%   2) NaOH component mass balance
%   3) Thermal energy balance with jacket/ambient heat transfer
eq1 = diff(V, t) == 6.5;
eq2 = diff(x, t) == (4.05 - 10 * x) / V;
eq3 = diff(T, t) == (747.16 - 12.608 * T) / V;

% Solve analytical expressions subject to initial conditions at t = 0
sol = dsolve(eq1, V(0) == 40, ...
             eq2, x(0) == 0.1, ...
             eq3, T(0) == 30);

% Create high-contrast light figure (prevents MATLAB R2025b dark-mode clashes)
fig = figure('Color', 'w', ...
             'Name', 'Unsteady CSTR Analytical Solution', ...
             'Position', [160, 80, 820, 740]);
try
    theme(fig, 'light');
catch
    % Fallback for MATLAB versions prior to R2025a
end

% --- Subplot 1: Tank Holdup Volume V(t) ---
ax1 = subplot(3, 1, 1);
fplot(ax1, sol.V, [0 10], 'Color', [0.00, 0.45, 0.74], 'LineWidth', 2.3);
title(ax1, 'Unsteady-State CSTR Analytical Solution (0–10 h)', ...
      'Color', 'k', 'FontSize', 13, 'FontWeight', 'bold');
ylabel(ax1, 'Volume V (m^3)', 'Color', 'k', 'FontSize', 11, 'FontWeight', 'bold');
ylim(ax1, [35 112]);
xlim(ax1, [0 10]);
lgd1 = legend(ax1, 'Tank Volume V(t)', 'Location', 'northwest');
set(lgd1, 'Color', 'w', 'TextColor', 'k', 'EdgeColor', [0.7 0.7 0.7], 'FontSize', 9.5);
set(ax1, 'Color', 'w', 'XColor', 'k', 'YColor', 'k', 'GridColor', [0.82 0.82 0.82], ...
    'GridAlpha', 0.85, 'LineWidth', 1.1, 'FontSize', 10.5, 'Box', 'on');
grid(ax1, 'on');

% --- Subplot 2: NaOH Concentration x(t) ---
% Dedicated scale prevents x(t) (0.1–0.34 kg/m^3) from looking flatlined near zero
ax2 = subplot(3, 1, 2);
fplot(ax2, sol.x, [0 10], 'Color', [0.85, 0.33, 0.10], 'LineWidth', 2.3);
ylabel(ax2, 'Conc. x (kg/m^3)', 'Color', 'k', 'FontSize', 11, 'FontWeight', 'bold');
ylim(ax2, [0.05 0.38]);
xlim(ax2, [0 10]);
lgd2 = legend(ax2, 'NaOH Concentration x(t)', 'Location', 'southeast');
set(lgd2, 'Color', 'w', 'TextColor', 'k', 'EdgeColor', [0.7 0.7 0.7], 'FontSize', 9.5);
set(ax2, 'Color', 'w', 'XColor', 'k', 'YColor', 'k', 'GridColor', [0.82 0.82 0.82], ...
    'GridAlpha', 0.85, 'LineWidth', 1.1, 'FontSize', 10.5, 'Box', 'on');
grid(ax2, 'on');

% --- Subplot 3: Tank Temperature T(t) ---
ax3 = subplot(3, 1, 3);
fplot(ax3, sol.T, [0 10], 'Color', [0.13, 0.55, 0.13], 'LineWidth', 2.3);
xlabel(ax3, 'Time (h)', 'Color', 'k', 'FontSize', 11, 'FontWeight', 'bold');
ylabel(ax3, 'Temp. T (°C)', 'Color', 'k', 'FontSize', 11, 'FontWeight', 'bold');
ylim(ax3, [25 60]);
xlim(ax3, [0 10]);
lgd3 = legend(ax3, 'Tank Temperature T(t)', 'Location', 'southeast');
set(lgd3, 'Color', 'w', 'TextColor', 'k', 'EdgeColor', [0.7 0.7 0.7], 'FontSize', 9.5);
set(ax3, 'Color', 'w', 'XColor', 'k', 'YColor', 'k', 'GridColor', [0.82 0.82 0.82], ...
    'GridAlpha', 0.85, 'LineWidth', 1.1, 'FontSize', 10.5, 'Box', 'on');
grid(ax3, 'on');

% Display values at t = 10 h in Command Window
fprintf('\n--- Analytical Results at t = 10 h ---\n');
fprintf('Final Volume V(10):        %.2f m^3\n', double(subs(sol.V, t, 10)));
fprintf('Final Concentration x(10): %.4f kg/m^3\n', double(subs(sol.x, t, 10)));
fprintf('Final Temperature T(10):   %.2f °C\n', double(subs(sol.T, t, 10)));


end
