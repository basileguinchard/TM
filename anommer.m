% Model Code 2020 — tau_b en fonction de cy/phi
% Hypothèse: s = 10*cy et cx = s/2  ->  cmax = s/2 = 5*cy  donc cmax/cy = 5 (constant)
% Domaine tracé: cy/phi ∈ [1, 3.5]  (=> cy >= phi)
clear all

% Constantes (matériaux / modèles)
fck       = 50;
sigma_sd  = 435;
ktcPO     = 1;
kbeb      = 0;
gamma_c   = 1.5;
alpha_3   = 0;
ptr       = 0;
ktcSP     = 1;

% Diamètres (une courbe par Ø)
diam = [8 12 16];

% Axe horizontal : cy/phi (domaine de validité)
ratio = linspace(1, 3.5, 180);   % cy/phi

% Préallocation
taub = zeros(length(diam), length(ratio));

% Calculs
for j = 1:length(diam)
    phi = diam(j);

    % Effet contrainte acier (constant ici)
    m = max([sigma_sd/435, (sigma_sd/435)^1.8]);

    for i = 1:length(ratio)
        cy = ratio(i) * phi;   % mm

        % Hypothèse géométrique normalisée
        s  = 10*cy;            % mm
        cx = s/2;              % mm

        % Géométrie MC2020
        cmin = min([cx, cy, s/2]);   % ici = cy
        cmax = max([s/2, cx]);       % ici = s/2 = 5*cy

        % alpha_2 (Eq. 20.2-6) + limitation à 1.6
        alpha_2 = (cmin/phi)^0.5 * (cmax/cmin)^0.15;
        alpha_2 = min(alpha_2, 1.6);

        % Confinement
        kconf = min([alpha_2 + alpha_3 + 1.5*ptr, 3.2 + 0.04*ptr]);

        % Longueur mini
        kmin = max([10*phi, 100, (sigma_sd*ktcPO/(8*fck^0.4))*phi]);

        % Longueur de base (MC2020)
        klbs = 67*m*ktcSP * ...
               ((gamma_c/1.5)^0.65) * ...
               ((25/fck)^0.45) * ...
               ((phi/25)^0.35) / kconf;

        % Longueur d'ancrage
        lbd = max([(klbs - kbeb)*phi, kmin]);

        % Contrainte d'adhérence
        taub(j,i) = (phi*sigma_sd)/(4*lbd);
    end
end

% Tracé (style rapport)
figure; hold on
lineStyles = {'-','--','-.'};   % plein, tireté, tiret-point

for j = 1:length(diam)
    plot(ratio, taub(j,:), ...
        'Color','k', ...
        'LineStyle', lineStyles{j}, ...
        'LineWidth', 1.2, ...
        'DisplayName', sprintf('\\phi = %d mm', diam(j)));
end

grid on
xlabel('$c_y/\phi\;[-]$', 'Interpreter','latex', 'FontSize',10)
ylabel('$\tau_b\;[\mathrm{MPa}]$', 'Interpreter','latex', 'FontSize',10)

legend('Location','southeast', 'FontName','Times New Roman', 'FontSize',10)
set(gca, 'FontName','Times New Roman', 'FontSize',10)