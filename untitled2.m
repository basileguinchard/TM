clear all; close all; clc;

%% === Données matériaux ===
f_cm        = 38;
E_ci        = 33600;
E_c1        = 16500;
epsilon_c1  = -2.3/1000;
epsilon_clim = -3.5/1000;     % limite MC 2020

f_cd        = 20;
yMe         = 1.2;
E_cd        = E_ci / yMe;
epsilon_c1d = -2/1000;        % début plateau SIA 262
epsilon_c2d = -3.5/1000;      % fin plateau / limite SIA 262

%% === Déformation ===
epsilon_c = linspace(0, epsilon_clim, 200);   % de 0 à epsilon_clim (négatif)

%% === Sigma-epsilon Model Code 2020 ===
sigma_c = f_cm .* ( ...
    - ( ((E_ci./E_c1) .* (epsilon_c./epsilon_c1) - (epsilon_c./epsilon_c1).^2) ...
        ./ ( 1 + ((E_ci./E_c1) - 2) .* (epsilon_c./epsilon_c1) ) ) );

%% === Sigma-epsilon SIA 262 (par morceaux) ===
sigma_c_262 = zeros(size(epsilon_c));   % initialisé à 0 partout

% 1) Partie non linéaire : de 0 jusqu'à epsilon_c1d
idx1 = (epsilon_c >= epsilon_c1d);   % epsilon_c1d < 0
eps1 = epsilon_c(idx1);

sigma_c_262(idx1) = f_cd .* ( ...
    ( (E_cd ./ (400 .* f_cd)) .* (eps1 ./ epsilon_c1d) ...
      - (eps1 ./ epsilon_c1d).^2 ) ...
    ./ ( 1 + ((E_cd ./ (400 .* f_cd)) - 2) .* (eps1 ./ epsilon_c1d) ) );

% 2) Plateau : sigma_c_262 = f_cd entre epsilon_c1d et epsilon_c2d
idx2 = (epsilon_c < epsilon_c1d) & (epsilon_c >= epsilon_c2d);
sigma_c_262(idx2) = f_cd;

% (en-dessous de epsilon_c2d, sigma_c_262 reste 0)

%% === Construction des courbes avec chute verticale à zéro ===

% MC 2020 : chute verticale à epsilon_clim
eps_mc_plot = [epsilon_c, epsilon_clim];
sig_mc_plot = [sigma_c, 0];

% SIA 262 : chute verticale à epsilon_c2d
mask_sia    = (epsilon_c >= epsilon_c2d);
eps_sia_plot = [epsilon_c(mask_sia), epsilon_c2d];
sig_sia_plot = [sigma_c_262(mask_sia), 0];

%% === Tracé ===
figure;
plot(eps_mc_plot*1000, -sig_mc_plot, 'LineWidth', 1.8,'LineStyle','-');  % MC 2020
hold on;
plot(eps_sia_plot*1000, sig_sia_plot, 'LineWidth', 1.8,'LineStyle','--'); % SIA 262

xlabel('\epsilon_c [‰]');    % déformation (en pour mille)
ylabel('\sigma_c [MPa]');    % contrainte (MPa)
title('Courbes \sigma_c - \epsilon_c (MC 2020 et SIA 262)');
grid on;

set(gca, 'XDir', 'reverse');   % 0 à gauche, valeurs négatives à droite
% pas de YDir reverse : on trace -sigma pour avoir la compression vers le haut

legend('MC 2020', 'SIA 262', 'Location', 'best');

% Optionnel : limiter les axes
xlim([-4 0]);   
%ylim([0 -45]);