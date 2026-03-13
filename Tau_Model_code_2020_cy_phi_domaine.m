% Model Code 2020 — tau_b en fonction de cy/phi
% NOIR = domaine de validité de alpha_2
% GRIS = hors domaine (affiché pour info)
clear all

% Constantes
cx        = 40;
s         = 150;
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

% Axe horizontal : cy/phi
ratio = linspace(1, 3.5, 180);   % cy/phi

% Préallocation
taub  = zeros(length(diam), length(ratio));
valid = false(length(diam), length(ratio));

% Calculs
for j = 1:length(diam)
    phi = diam(j);

    for i = 1:length(ratio)
        cy = ratio(i) * phi;

        % Géométrie
        cmin = min([cx, cy, s/2]);
        cmax = max([s/2, cx]);
        ratio_c = cmax / cmin;

        % Domaine de validité MC2020 (Eq. 20.2-6)
        valid(j,i) = (cmin >= phi) && (cmin <= 3.5*phi) && (ratio_c >= 1) && (ratio_c <= 5);

        % alpha_2 : formule uniquement si valide, sinon alpha_2 = 1 (hypothèse)
        if valid(j,i)
            alpha_2 = (cmin/phi)^0.5 * (ratio_c)^0.15;
            alpha_2 = min(alpha_2, 1.6);
        else
            alpha_2 = 1;
        end

        % Effet contrainte acier
        m = max([sigma_sd/435, (sigma_sd/435)^1.8]);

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

% Tracé : GRIS partout + NOIR seulement sur les points valides (NaN coupe la ligne)
figure; hold on

lineStyles = {'-','--','-.'};   % plein, tireté, tiret-point

for j = 1:length(diam)
    % 1) Courbe complète (gris)
    plot(ratio, taub(j,:), ...
        'Color', [0.65 0.65 0.65], ...
        'LineStyle', lineStyles{j}, ...
        'LineWidth', 1.0, ...
        'HandleVisibility','off');

    % 2) Partie valide (noir) avec NaN hors domaine
    yv = taub(j,:);
    yv(~valid(j,:)) = NaN;

    plot(ratio, yv, ...
        'Color', 'k', ...
        'LineStyle', lineStyles{j}, ...
        'LineWidth', 1.2, ...
        'DisplayName', sprintf('\\phi = %d mm', diam(j)));
end

grid on

xlabel('$c_y/\phi\;[-]$', 'Interpreter','latex', 'FontSize',10)
ylabel('$\tau_b\;[\mathrm{MPa}]$', 'Interpreter','latex', 'FontSize',10)

legend('Location','southeast', 'FontName','Times New Roman', 'FontSize',10)
set(gca, 'FontName','Times New Roman', 'FontSize',10)
