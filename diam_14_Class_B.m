% Chargement des données pour steeldata topar 500 s (von Moos) diam 14
% année 1994
A1 = load("alpha_phi14_bilinear.mat");
A2 = load("alpha_phi14_cold_worked.mat");
A3 = load("alpha_phi14_hot_rolled.mat");

%SIA 262 2013
alpha_SIA_262 = min( max(20 + 10000 .* A2.eps_x, 20), 45 );

%Model Code 2020
ductility = 'B'; %Classe de ductilité
switch ductility
    case 'A'
        alpha_MC2020 = 20 + 4000 .* A2.eps_x;
    case 'B'
        alpha_MC2020 = 15 + 3000 .* A2.eps_x;
    case {'C','D'}
        alpha_MC2020 = 13 + 2500 .* A2.eps_x;
    otherwise
        error('Classe de ductilité inconnue. Choisissez A, B, C ou D.');
end

%SIA 262 2025 
switch ductility
    case 'A'
        alpha_SIA_262_2025 = max(20 + 10000 .* A2.eps_x, 20);
    case {'C','B'}
        alpha_SIA_262_2025 = 18 + 0.*A2.eps_x;
    otherwise
        error('Classe de ductilité inconnue. Choisissez A, B, C ou D.');
end


figure; hold on; grid on; box on;

% === cold worked (bleu)
plot(A2.eps_x, A2.alpha(2,:), 'b--',  'LineWidth', 1.6, 'DisplayName', 'ϕ12 cold worked - sup');
plot(A2.eps_x, A2.alpha(1,:), 'b-', 'LineWidth', 1.6, 'DisplayName', 'ϕ12 cold worked - inf');

% === hot rolled (rouge)
plot(A3.eps_x, A3.alpha(2,:), 'r--',  'LineWidth', 1.8, 'DisplayName', 'ϕ12 hot rolled - sup');
plot(A3.eps_x, A3.alpha(1,:), 'r-', 'LineWidth', 1.6, 'DisplayName', 'ϕ12 hot rolled - inf');

% === bilinear (vert)
plot(A1.eps_x, A1.alpha(2,:), 'g--',  'LineWidth', 1.6, 'DisplayName', 'ϕ12 bilinear - sup');
plot(A1.eps_x, A1.alpha(1,:), 'g-', 'LineWidth', 1.6, 'DisplayName', 'ϕ12 bilinear - inf');

plot(A2.eps_x, alpha_SIA_262, 'c-', 'LineWidth', 1.6, 'DisplayName', 'SIA 262:2013'); 
plot(A2.eps_x, alpha_MC2020,  'm-','LineWidth', 1.6, 'DisplayName', 'MC2020');
plot(A2.eps_x, alpha_SIA_262_2025, 'y--','LineWidth', 1.6, 'DisplayName', 'SIA 262:2025');
xlabel('\epsilon_x');
ylabel('\alpha');
title('Comparaison des lois constitutives – α_{sup} et α_{inf}');
legend('Location','best');
