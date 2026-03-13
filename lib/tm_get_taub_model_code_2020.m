function taub = tm_get_taub_model_code_2020(diam,cy,cx,s,fck, sigma_sd,ktcPO,kbeb,gamma_c,alpha_3,ptr,ktcSP)

arguments (Input)
    diam            (1,1) double
    cy              (1,1) double
    cx              (1,1) double
    s               (1,1) double
    fck             (1,1) double
    sigma_sd        (1,1) double
    ktcPO           (1,1) double
    kbeb            (1,1) double
    gamma_c         (1,1) double
    alpha_3         (1,1) double
    ptr             (1,1) double
    ktcSP           (1,1) double


end

arguments (Output)
    taub   (1,1) double
    
end

cmin = min ([cx, cy, s/2]);
cmax = max([s/2, cx]);
alpha_2 = (cmin/diam)^0.5 * (cmax/cmin)^0.15;
alpha_2 = min(alpha_2, 1.6);
m = max([sigma_sd/435, (sigma_sd/435)^1.8]);
kconf = min([alpha_2+alpha_3+1.5*ptr, 3.2+0.04*ptr]);
kmin = max([10*diam, 100, sigma_sd*ktcPO/(8*fck^0.4)*diam]);
klbs = 67*m*ktcSP*(((gamma_c/1.5)^0.65)*((25/fck)^0.45)*((diam/25)^0.35))/kconf;

lbd = max([(klbs-kbeb)*diam,kmin]);
taub = (diam*sigma_sd)/(4*lbd);
