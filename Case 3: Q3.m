% Author: Abdalla Yusuf | Copyright (c) 2026
% Vapor Pressure Correlation of 2-Methyl-2-pentanethiol (Pv vs. T)

function Q3
% Discrete temperature range (°C) at 10 °C intervals
T = (60:10:160)';

% 4th-order polynomial vapor pressure correlation (Pv in mmHg, T in °C)
calcPv = @(temp) 1.827e-6 * temp.^4 + 1.352e-4 * temp.^3 ...
               - 0.004317 * temp.^2 + 1.05128 * temp - 14.817;

Pv = calcPv(T);

% Fine temperature grid for a smooth continuous curve
T_fine  = linspace(60, 160, 300)';
Pv_fine = calcPv(T_fine);

% Create high-contrast light figure (prevents MATLAB R2025b dark-mode clashes)
fig = figure('Color', 'w', ...
             'Name', 'Vapor Pressure of 2-Methyl-2-pentanethiol', ...
             'Position', [180, 140, 800, 520]);
try
    theme(fig, 'light');
catch
    % Fallback for MATLAB versions prior to R2025a
end

ax = axes(fig);
hold(ax, 'on');

% Smooth correlation curve + discrete 10 °C evaluation markers
plot(ax, T_fine, Pv_fine, '-', ...
     'Color', [0.00, 0.45, 0.74], ...
     'LineWidth', 2.3);
plot(ax, T, Pv, 'o', ...
     'Color', [0.00, 0.32, 0.58], ...
     'MarkerSize', 7.5, ...
     'MarkerFaceColor', [0.15, 0.55, 0.85], ...
     'LineWidth', 1.4);

% Reference line for standard atmospheric pressure (760 mmHg)
yline(ax, 760, '--', '760 mmHg (1 atm)', ...
      'Color', [0.55, 0.15, 0.15], ...
      'LineWidth', 1.3, ...
      'LabelHorizontalAlignment', 'left', ...
      'LabelVerticalAlignment', 'bottom', ...
      'FontSize', 9.5, ...
      'FontWeight', 'bold');

hold(ax, 'off');

% Publication-grade formatting
title(ax, 'Vapor Pressure of 2-Methyl-2-pentanethiol (60–160 °C)', ...
      'Color', 'k', 'FontSize', 13.5, 'FontWeight', 'bold');
xlabel(ax, 'Temperature [°C]', 'Color', 'k', 'FontSize', 11.5, 'FontWeight', 'bold');
ylabel(ax, 'Vapor Pressure P_v [mmHg]', 'Color', 'k', 'FontSize', 11.5, 'FontWeight', 'bold');

xlim(ax, [55 165]);
ylim(ax, [0 2000]);
xticks(ax, 60:10:160);

lgd = legend(ax, 'Polynomial Correlation', 'Evaluated Points (10 °C step)', ...
             'Location', 'northwest');
set(lgd, 'Color', 'w', 'TextColor', 'k', 'EdgeColor', [0.7 0.7 0.7], 'FontSize', 10);

set(ax, 'Color', 'w', 'XColor', 'k', 'YColor', 'k', ...
    'GridColor', [0.82 0.82 0.82], 'GridAlpha', 0.85, ...
    'LineWidth', 1.1, 'FontSize', 10.5, 'Box', 'on');
grid(ax, 'on');

% Print formatted vapor pressure table to Command Window
fprintf('\n--- Vapor Pressure of 2-Methyl-2-pentanethiol ---\n');
fprintf('%12s | %15s\n', 'Temp (°C)', 'Pv (mmHg)');
fprintf('-----------------------------\n');
for i = 1:length(T)
    fprintf('%12.0f | %15.2f\n', T(i), Pv(i));
end


end
