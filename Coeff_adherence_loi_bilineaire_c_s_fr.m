clear all
diam = 16; % Diamètre en [mm]
c = 40; % Enrobage [mm[
s = 200; % Espacement des barres d'armatures [mm]
fr = 0.057; %Surface projetée des nervures
Es = 200000;
Ec = 30000;
n = Es/Ec;
rho = 1/100;
fsy = 500;
fsu = 600;
fc = 32;
fct = 0.3*fc^(2/3);
kb_c = 0.5+ 0.5 * c/diam;
kb_c = min(kb_c, 1);
kb_s = (s-diam)/(5*diam);
kb_s = min(kb_s, 1);
kb_fr = 0.55 + 8*fr;
kb_fr = min(kb_fr,1);
taub0 = kb_fr*kb_c*kb_s*(0.6*fc^(2/3));
taub1 = taub0/2;

% Module d'écrouissage
Esh = 6000;            % [MPa] valeur de module écrouissage (corrige si besoin)
epsisu = 0.10;         % 10%
epsismax = epsisu;
sigmasr = (fct/rho) * (rho*(n-1));
sigmasmax = sigmasr;
pas = 1;
sigmasmax_fin = fsu;

l0 = (diam*fct*(1-rho))/(4*taub0*rho);
srm = 1.5*l0;          % longueur moyenne des fissures
%srm = 200;
% Déformations caractéristiques
epsisy = fsy/Es;
epsish = epsisy;       % ici palier jusqu'à la même valeur

%% Acier armature avec loi bilinéaire 
eps = [];
kappa_s  = [];
sigma_vals = [];
epsis_vals = [];

while sigmasmax <= sigmasmax_fin
    
    % ========= loi matériau (sigma-eps_s) =========
    if sigmasmax <= fsy
        % Zone élastique
        epsis = sigmasmax/Es;
    elseif sigmasmax <= fsu
        % Zone écrouissage
        epsis = epsisy + (sigmasmax - fsy)/Esh;
    else
        % Plateau final
        epsis = epsisu;
    end
    
    % ========= eps_sm (fissuration) =========
    if sigmasmax <= fsy
        % Pour sigmasmax ≤ fsy
        epsism = sigmasmax/Es - (taub0*srm)/(Es*diam);
        
    elseif sigmasmax <= (fsy + (2*taub1*srm)/diam)
        % Pour fsy ≤ sigmasmax ≤ (fsy + (2*taub1*srm)/diam)
        epsism = (((sigmasmax-fsy)^2)*diam)/(4*Esh*taub1*srm)*(1-(Esh*taub0)/(Es*taub1)) ...
                + (((sigmasmax-fsy)/Es)*taub0/taub1 + (epsisy- (taub0*srm)/(Es*diam)));
        
    elseif sigmasmax <= fsu
        % Pour (fsy + (2*taub1*srm)/diam) ≤ sigmasmax ≤ fsu
        epsism = (sigmasmax-fsy)/Esh + (epsisy-((taub1*srm)/(Esh*diam)));
    end
    
    % ========= stockage =========
    eps = [eps; epsism];
    epsis_vals = [epsis_vals; epsis];
    kappa_s = [kappa_s; epsism/epsis];
    sigma_vals = [sigma_vals; sigmasmax];
    
    sigmasmax = sigmasmax + pas;
end

% Tracés
figure;
subplot(2,1,1);
plot(epsis_vals, sigma_vals, 'b-', 'LineWidth', 2);
ylabel('\sigma_{max} [MPa]');
xlabel('\epsilon_{s}');
title('Courbe \epsilon_{s} en fonction de \sigma_{max}');
grid on;

subplot(2,1,2);
plot(epsis_vals, kappa_s, 'r-', 'LineWidth', 2);
xlabel('\epsilon_{s}');
ylabel('\kappa_s = \epsilon_{sm}/\epsilon_{s}');
title('Diagramme \kappa_s - \epsilon_{s}');
ylim([0 1]);   % borne verticale de 0 à 1
grid on;
