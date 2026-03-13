%% SIA 262 – Effort tranchant de calcul V_Rd en fonction de l'angle alpha
clear; clc; close all;

%% Données
phi  = 12;          % [mm]
s    = 150;         % [mm]
fck  = 50;          % [MPa]
fsd  = 435;         % [MPa]
z    = 1.0;         % [m]
bw   = 250;         % [mm]
kc   = 0.55;        % [-]
beta = 90;          % [°]

%% Hypothèses / conversions
z_mm = z * 1000;    % [mm]
n_legs = 2;

As1 = pi * phi^2 / 4;   % [mm²]
Asw = n_legs * As1;     % [mm²]

gamma_c = 1.5;
fcd = fck / gamma_c;    % [MPa]

%% Domaine de l'angle alpha
alpha_deg = linspace(5,45,600);   % [°]
alpha = deg2rad(alpha_deg);
beta_r = deg2rad(beta);

%% Efforts tranchants – SIA 262
V_Rd_s = (Asw/s) * fsd * z_mm .* (cot(alpha) + cot(beta_r)) .* sin(beta_r);         
V_Rd_c = bw * z_mm * kc * fcd .* (cos(alpha) + cot(beta_r).*sin(alpha)) .* sin(alpha);

%% Conversion en kN
V_Rd_s = V_Rd_s / 1000;   
V_Rd_c = V_Rd_c / 1000;

%% Plot
figure('Color','w');
plot(alpha_deg, V_Rd_s, 'LineWidth', 2); hold on;
plot(alpha_deg, V_Rd_c, 'LineWidth', 2);
grid on; box on;

xlabel('\alpha [°]','FontName','Arial');
ylabel('V_{Rd} [kN]','FontName','Arial');

% Laisser de la place pour le titre
set(gca,'Units','normalized','Position',[0.10 0.12 0.85 0.70]);
set(gca,'FontName','Arial');

% ---- TITRES ----
t1 = 'SIA 262 – V_{Rd,s} et V_{Rd,c} en fonction de \alpha';
t2 = sprintf('f_{cd}=%.1f [MPa] | f_{sd}=%.0f [MPa] | s=%d [mm] | b_w=%d [mm] | k_c=%.2f [-] | \\beta=%d [°] | z=%.2f [m]', ...
             fcd, fsd, s, bw, kc, beta, z);

% Titre principal (gras)
title(t1,'FontName','Arial','FontWeight','bold');

% Sous-titre (normal, PAS gras)
text(0.5, 1.02, t2, ...
     'Units','normalized', ...
     'HorizontalAlignment','center', ...
     'FontName','Arial', ...
     'FontWeight','normal', ...
     'FontSize',10);

legend({'V_{Rd,s} acier','V_{Rd,c} béton'}, ...
       'Location','northeast','FontName','Arial');
