clear all
f_cm        = 38;
E_ci        = 33600;
E_c1        = 16500;
epsilon_c1  = -2.3/1000;
epsilon_clim = -3.5/1000;

f_cd        = 20;
yMe         = 1.2;
E_cd        = E_ci/yMe;
epsilon_c1d = -2/1000;  
epsilon_c2d = -3.5/1000;



epsilon_c = linspace(0, epsilon_clim, 200);   % de 0 à epsilon_clim (négatif)

% Sigma-epsilon model code 2020
sigma_c = f_cm .* ( ...
    - ( ((E_ci./E_c1) .* (epsilon_c./epsilon_c1) - (epsilon_c./epsilon_c1).^2) ...
        ./ (1 + ((E_ci./E_c1) - 2) .* (epsilon_c./epsilon_c1)) ) );

% sigma-epsilon sia 262
%sigma_c_262 = f_cd .* ( ...
 %   ( (E_cd ./ (400 .* f_cd)) .* (epsilon_c ./ epsilon_c1d) ...
  %    - (epsilon_c ./ epsilon_c1d).^2 ) ...
   % ./ ( 1 + ((E_cd ./ (400 .* f_cd)) - 2) .* (epsilon_c ./ epsilon_c1d) ) );

   sigma_c_262 = zeros(size(epsilon_c));   % initialisé à 0 partout

% --- 1) Partie non linéaire : de 0 jusqu'à epsilon_c1d ---
idx1 = (epsilon_c >= epsilon_c1d);   % attention : epsilon_c1d < 0
eps1 = epsilon_c(idx1);

sigma_c_262(idx1) = f_cd .* ( ...
    ( (E_cd ./ (400 .* f_cd)) .* (eps1 ./ epsilon_c1d) ...
      - (eps1 ./ epsilon_c1d).^2 ) ...
    ./ ( 1 + ((E_cd ./ (400 .* f_cd)) - 2) .* (eps1 ./ epsilon_c1d) ) );

% --- 2) Plateau : sigma_c_262 = f_cd entre epsilon_c1d et epsilon_c2d ---
% (epsilon_c2d est plus négatif que epsilon_c1d)
idx2 = (epsilon_c < epsilon_c1d) & (epsilon_c >= epsilon_c2d);
sigma_c_262(idx2) = f_cd;

% --- 3) En-dessous de epsilon_c2d : sigma_c_262 reste à 0 (déjà initialisé) ---



figure;
plot(epsilon_c*1000, sigma_c, 'LineWidth', 1.8);  % on inverse sigma pour aller vers le haut
xlabel('\epsilon_c [‰]');    % déformation (en pour mille)
ylabel('\sigma_c [MPa]');    % contrainte (MPa)
title('Courbe \sigma_c - \epsilon_c (Model Code 2020)');
grid on;
hold on;
plot(epsilon_c*1000, -sigma_c_262, 'LineWidth', 1.8);



% === Ajustement des axes ===
set(gca, 'XDir', 'reverse');% 0 → gauche, valeurs négatives → droite
set(gca, 'YDir', 'reverse');
