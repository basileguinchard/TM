function taub = tm_get_taub_sia_262_2025(diam,cy,cx,s,kcp,fck,sigma_sd)

arguments (Input)
    diam            (1,1) double
    cy              (1,1) double
    cx              (1,1) double
    s               (1,1) double
    kcp             (1,1) double
    fck             (1,1) double
    sigma_sd        (1,1) double
end

arguments (Output)
    taub   (1,1) double
    
end

cd = min([0.5*s, cx, cy, 3.75*diam]);

if cd < diam
    cd_used = diam;
    k_lbd = 1 / (0.5 + 0.5 * (cd/diam));
else
    cd_used = cd;
    k_lbd = 1;
end


lbd = 50*kcp*diam*((sigma_sd/435)^(3/2))*((25/fck)^(1/2))*((diam/20)^(1/3))*(1.5*diam/cd_used)^(1/2);
lbd = k_lbd * lbd;

taub = (diam*sigma_sd)/(4*lbd);