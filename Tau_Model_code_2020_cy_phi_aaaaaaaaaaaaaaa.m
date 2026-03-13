% Model Code 2020 — tau_b en fonction de cy/phi (domaine de validité garanti)
% Hypothèse de normalisation : cx = s/2 et s = 10*phi  ->  cmax = s/2 = 5*phi
% Pour ratio = cy/phi dans [1, 3.5] :  phi <= cmin <= 3.5*phi  et  1 <= cmax/cmin <= 5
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

% Axe horizontal : cy/phi (uniquement domaine de validité)
ratio = linspace(1, 3.5, 180);

% Préallocation
taub = zeros(length(diam), length(ratio));
lbd  = zeros(length(diam), length(ratio)); %#ok<NASGU>

% Calculs
for j = 1:length(diam)
    phi = diam(j);

    % Normalisation géométrique (garantit validité)
    s  = 10*phi;      % mm
    cx = s/2;         % mm  -> cx = s/2

    for i = 1:length(ratio)
        cy = ratio(i) * phi;

        % Géométrie
        cmin = min([cx, cy, s/2]);   % ici = min(s/2, cy) car cx=s/2
        cmax = max([s/2, cx]);       % ici = s/2

        alpha_2 = min([(cmin/phi)^0.5 * (cmax/cmin)^0.15, 1.6]);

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
        lbd(j,i) = max([(klbs - kbeb)*phi, kmin]);

        % Contrainte d'adhérence
        taub(j,i) = (phi*sigma_sd)/(4*lbd(j,i));
    end
end

% Tracé : X = cy/phi
figure; hold on
lineStyles = {'-','--','-.'};

for j = 1:length(diam)
    plot(ratio, taub(j,:), ...
        'Color','k', ...
        'LineStyle', lineStyles{j}, ...
        'LineWidth', 1.2, ...
        'DisplayName', sprintf('\\phi = %d mm', diam(j)));
end

grid on
ylim ([0,7])
yticks(0:0.5:7)
xlabel('$c_y/\phi\;[-]$', ...
    'Interpreter','latex', ...
    'FontSize',10)

ylabel('$\tau_b\;[\mathrm{MPa}]$', ...
    'Interpreter','latex', ...
    'FontSize',10)

legend('Location','southeast', ...
    'FontName','Times New Roman', ...
    'FontSize',10)

set(gca, ...
    'FontName','Times New Roman', ...
    'FontSize',10)