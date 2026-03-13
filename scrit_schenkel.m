diam    = linspace(0,20,1000);
gamma   = 30;
c1      = 0;
c2      = 5;
c3      = 10;
c4      = 15;
c5      = 20;
c6      = 25;
c7      = 30;
c8      = 35;
c9      = 55;
% entre axe
% scrit1 = diam + (2*c1+diam)/(tand(gamma));
% scrit2 = diam + (2*c2 + diam) / (tand(gamma));
% scrit3 = diam + (2*c3 + diam) / (tand(gamma));
% scrit4 = diam + (2*c4 + diam) / (tand(gamma));
% scrit5 = diam + (2*c5 + diam) / (tand(gamma));
% scrit6 = diam + (2*c6 + diam) / (tand(gamma));

%espacement
scrit1 = (2*c1+diam)/(tand(gamma));
scrit2 = (2*c2 + diam) / (tand(gamma));
scrit3 = (2*c3 + diam) / (tand(gamma));
scrit4 = (2*c4 + diam) / (tand(gamma));
scrit5 = (2*c5 + diam) / (tand(gamma));
scrit6 = (2*c6 + diam) / (tand(gamma));
scrit7 = (2*c7 + diam) / (tand(gamma));
scrit8 = (2*c8 + diam) / (tand(gamma));
scrit9 = (2*c9 + diam) / (tand(gamma));

figure;

colors = lines(9);  % couleurs automatiques
plot(diam, scrit1, 'LineWidth', 1.5, 'LineStyle', '-',  'Color', colors(1,:)); hold on;
plot(diam, scrit2, 'LineWidth', 1.5, 'LineStyle', '-', 'Color', colors(2,:));
plot(diam, scrit3, 'LineWidth', 1.5, 'LineStyle', '-',  'Color', colors(3,:));
plot(diam, scrit4, 'LineWidth', 1.5, 'LineStyle', '-', 'Color', colors(4,:));
plot(diam, scrit5, 'LineWidth', 1.5, 'LineStyle', '-', 'Color', colors(5,:));
plot(diam, scrit6, 'LineWidth', 1.5, 'LineStyle', '-',  'Color', colors(6,:));
plot(diam, scrit7, 'LineWidth', 1.5, 'LineStyle', '-',  'Color', colors(7,:));
plot(diam, scrit8, 'LineWidth', 1.5, 'LineStyle', '-',  'Color', colors(8,:));
plot(diam, scrit9, 'LineWidth', 1.5, 'LineStyle', '-',  'Color', colors(9,:));


% Mise en forme des axes
xlabel('$\phi$', 'Interpreter', 'latex');

ylabel('$s_{\mathrm{crit}} \; (\mathrm{mm})$', 'Interpreter', 'latex');
% Légende
legend( ...
    '$c = 0 \,\text{mm}$', ...
    '$c = 5 \,\text{mm}$', ...
    '$c = 10 \,\text{mm}$', ...
    '$c = 15 \,\text{mm}$', ...
    '$c = 20 \,\text{mm}$', ...
    '$c = 25 \,\text{mm}$', ...
    '$c = 30 \,\text{mm}$', ...
    '$c = 35 \,\text{mm}$', ...
    '$c = 55 \,\text{mm}$', ...
    'Interpreter', 'latex', ...
    'Location', 'northwest');


% Titre avec gamma
title('$s_{\mathrm{crit}}$ pour $\gamma = 30^\circ$', 'Interpreter', 'latex');


hold off; % Release the plot hold