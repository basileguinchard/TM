clear all
% Diamètre en [mm]
diam = 10;
Es = 200000;
Ec = 30000;
n = Es/Ec;
rho = 1/100;
fsy = 500;
fsu = 600;
fc = 32;
fct = 0.3*fc^(2/3);
taub0 = 2*0.6*fc^(2/3);
taub1 = 2*0.3*fc^(2/3);
% Module d'écrouissage => jusqu'a quel valeur epsi courbe sigma epsi va
Esh = 6;
epsisu = 10/100;
epsismax = epsisu;
sigmasr = (fct/rho) * (1*rho*(n-1));
sigmasmax = sigmasr;
pas = 1;
sigmasmax_fin = fsu;
l0 = (diam*fct*(1-rho))/(4*taub0*rho);
% longueur moyenne des fissures
srm = 1.5*l0; 
epsisy = 0.2/100;
epsish = 0.2/100; 
kb = 2/1000;
ka = kb;
alpha = (log((epsisu-fsu/Es)/ka))/(log(fsu/fsy));
kc = fsy/(kb^(1/alpha));

%% Contrainte-défromation armature formé à froid
%epsis = (sigmas/Es) + (sigmas/kc)^alpha ;
%% Acier armature formé à froid
eps =[];
kappa_s  = [];
sigma_vals = [];
epsis_vals = [];

while sigmasmax <= sigmasmax_fin
    if sigmasmax <= fsy
% Pour sigmasmax ≤ fsy
%epsism = sigmasmax/Es - (taub0*srm)/(Es*diam) + (diam/(2*taub0*srm))*(1/((alpha+1)*((kc)^alpha)))*(((sigmasmax)^(alpha+1))-((sigmasmax-(2*taub0*srm)/(diam))^(alpha+1)));
epsism = (sigmasmax./Es)-(taub0.*srm)./(Es.*diam)+(diam./(2.*taub0.*srm)) .* (1./((alpha+1).*(kc.^alpha))) .*( (sigmasmax.^(alpha+1)) - ((sigmasmax - (2.*taub0.*srm)./diam).^(alpha+1)) );
    
    elseif sigmasmax <=  fsy + (2*taub1*srm)/diam
% Pour fsy ≤ sigmasmax ≤ (fsy + (2*taub1*srm)/diam)
%epsism = (diam/(4*Es*taub1*srm)) * (((sigmasmax-fsy)^2)*(1-taub0/taub1)+(2*Es)/((alpha+1)*(kc^alpha))* (((sigmasmax)^(alpha+1))-((fsy)^(alpha+1))*(1-taub1/taub0)-(taub1/taub0)*(fsy+(taub0/taub1)*(sigmasmax-fsy)-((2*taub0*srm)/diam))^(alpha+1)))+(taub0/taub1)*((sigmasmax/Es)-(fsy/Es)*(1-(taub1/taub0)))-((taub0*srm)/(Es*diam)); 
epsism = (diam./(4.*Es.*taub1.*srm)) .* (((sigmasmax - fsy).^2) .* (1 - taub0./taub1) + (2.*Es)./((alpha+1).*(kc.^alpha)) .* ((sigmasmax.^(alpha+1)) - (fsy.^(alpha+1)) .* (1 - taub1./taub0) - (taub1./taub0) .* (fsy + (taub0./taub1).*(sigmasmax - fsy) - (2.*taub0.*srm)./diam).^(alpha+1))) + (taub0./taub1) .* ((sigmasmax./Es) - (fsy./Es).*(1 - taub1./taub0)) - (taub0.*srm)./(Es.*diam);

    elseif sigmasmax <= fsu 
% Pour (fsy + ((2*taub1*srm)/diam) ≤ sigmasmax ≤ fsu
%epsism = sigmasmax/Es - (taub1*srm)/(Es*diam) + (diam/(2*taub1*srm))*(1/((alpha+1)*((kc)^alpha)))*(((sigmasmax)^(alpha+1))-((sigmasmax-(2*taub1*srm)/(diam))^(alpha+1)));
epsism = (sigmasmax./Es) - (taub1.*srm)./(Es.*diam) + (diam./(2.*taub1.*srm)) .* (1./((alpha+1).*(kc.^alpha))) .* ((sigmasmax.^(alpha+1)) - ((sigmasmax - (2.*taub1.*srm)./diam).^(alpha+1)));

    
    end
    epsis = (sigmasmax./Es) + (sigmasmax./kc).^alpha;

    %Stockage
    eps = [eps; epsism];
    sigma_vals = [sigma_vals; sigmasmax];
    epsis_vals  = [epsis_vals; epsis];
    kappa_s = [kappa_s; epsism/epsis];
  
    sigmasmax = sigmasmax + pas;
end
figure;
subplot(3,1,1);
plot(epsis_vals, sigma_vals, 'b-', 'LineWidth', 2);
ylabel('\sigma_{max} [MPa]');
xlabel('\epsilon_{s}');
title('Courbe \epsilon_{s} en fonction de \sigma_{max}');
grid on;

subplot(3,1,2);
plot(epsis_vals, kappa_s, 'r-', 'LineWidth', 2);
xlabel('\epsilon_{smax}');
ylabel('\kappa_s = \epsilon_{sm}/\epsilon_{smax}');
title('Diagramme \kappa_s - \epsilon_{sm}');
ylim([0 1]);
grid on;

subplot(3,1,3);
plot(epsis_vals, eps, 'r-', 'LineWidth', 2);
xlabel('\epsilon_{smax}');
ylabel('\epsilon_{sm}');
title('Diagramme \epsilon_{sm} - \epsilon_{sm}');
%ylim([0 1]);
grid on;