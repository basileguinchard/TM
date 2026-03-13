%% Pour enrobage réduit
diam        = 8;
cx          = 40;
cs          = 200;

% vecteur des rapports cy/diam de 1 à 0
r = linspace(1,0,1001);      % r = cy/diam
% cy correspondant
cy = r * diam;               % cy varie de diam à 0
%cd          = min([0.5*cs, cx, cy, 3.75*diam]);
cd = min([ 0.5*cs * ones(size(cy)); ...
           cx     * ones(size(cy)); ...
           cy; ...
           3.75*diam * ones(size(cy)) ], [], 1);


fck         = 50;
sigma_sd    = 435; 
kcp         =1;     % kcp =1,0 pour de bonnes conditions d'adhérence selon la figure36b 
                    % kcp = 1,2 pour des conditions d'adhérence modérées selon la même figure
                    % kcp = 1,4 pour des bétonnages sous bentonite ou matériau similaire


%lbd     = 50*kcp*diam*(((sigma_sd/435)^(3/2))*((25/fck)^(1/2))*((diam/20)^(1/3))*(((1.5*diam)/cd)^(1/2)));
lbd = 50 * kcp * diam .* ( (sigma_sd/435).^(3/2) .* ...
                           (25/fck).^(1/2) .* ...
                           (diam/20).^(1/3) .* ...
                           ((1.5*diam)./cd).^(1/2) );

%fbd_eq  = (diam*sigma_sd)/(4*lbd);
fbd_eq = (diam * sigma_sd) ./ (4 * lbd);

figure;
plot(r, fbd_eq,'LineWidth',1.5);
grid on;
xlabel('c_y / d');
ylabel('f_{bd,eq}');
title('f_{bd,eq} en fonction de c_y/d')
hold on;

fctm         = 2.2;
fbd_2013_max = 1.4*fctm/1.5;
fbd_2013     = fbd_2013_max * (0.5 + 0.5*r);   % ou fbd_2013_max * (r + 1) / 2

plot(r, fbd_2013, LineWidth=1.5,Color="r");
legend( sprintf('f_{bd,eq SIA 2025} (d = %d mm, f_{ck} = %d MPa)', diam, fck), ...
        sprintf('f_{bd,2013} (d = %d mm, f_{ck} = %d MPa)', diam, fck), ...
        'Location','best' );


%% Pour espacement réduit
diam        = 8;
cy          = 80;
cx          = 80;


% vecteur des rapports cs/diam de 1 à 6
r = linspace(1,6,1001);      % r = cs/diam
% cy correspondant
cs = r * diam;               % cs varie de diam à 6*diam
%cd          = min([0.5*cs, cx, cy, 3.75*diam]);
cd = min([ 0.5*cs; ...
           cx      * ones(size(cs)); ...
           cy      * ones(size(cs)); ...
           3.75*diam * ones(size(cs)) ], [], 1);


fck         = 50;
sigma_sd    = 435; 
kcp         =1;     % kcp =1,0 pour de bonnes conditions d'adhérence selon la figure36b 
                    % kcp = 1,2 pour des conditions d'adhérence modérées selon la même figure
                    % kcp = 1,4 pour des bétonnages sous bentonite ou matériau similaire


%lbd     = 50*kcp*diam*(((sigma_sd/435)^(3/2))*((25/fck)^(1/2))*((diam/20)^(1/3))*(((1.5*diam)/cd)^(1/2)));
lbd = 50 * kcp * diam .* ( (sigma_sd/435).^(3/2) .* ...
                           (25/fck).^(1/2) .* ...
                           (diam/20).^(1/3) .* ...
                           ((1.5*diam)./cd).^(1/2) );

%fbd_eq  = (diam*sigma_sd)/(4*lbd);
fbd_eq = (diam * sigma_sd) ./ (4 * lbd);

figure;
plot(r, fbd_eq,'LineWidth',1.5);
grid on;
xlabel('c_s / d');
ylabel('f_{bd,eq}');
title('f_{bd,eq} en fonction de c_s/d')
hold on;

fctm = 4.1;
fbd_max_2013 = 1.4 * fctm / 1.5;
fbd_2013 = fbd_max_2013 * (r - 1) / 5;   % (r-1)/(6-1)
plot(r, fbd_2013, LineWidth=1.5,Color="r");
legend( sprintf('f_{bd,eq SIA 2025} (d = %d mm, f_{ck} = %d MPa)', diam, fck), ...
        sprintf('f_{bd,2013} (d = %d mm, f_{ck} = %d MPa)', diam, fck), ...
        'Location','best' );
