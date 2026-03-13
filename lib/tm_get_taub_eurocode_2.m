function taub = tm_get_taub_eurocode_2(diam,cy,cx,s,fctm,neta_1,neta_2,sigma_sd,gamma_c,alpha_1,alpha_3,alpha_4,alpha_5)

arguments (Input)
    diam            (1,1) double
    cy              (1,1) double
    cx              (1,1) double
    s               (1,1) double
    fctm            (1,1) double
    neta_1          (1,1) double
    neta_2          (1,1) double
    sigma_sd        (1,1) double
    gamma_c         (1,1) double
    alpha_1         (1,1) double
    alpha_3         (1,1) double
    alpha_4         (1,1) double
    alpha_5         (1,1) double



end

arguments (Output)
    taub   (1,1) double
    
end

cd          = min ([s/2, cx,cy]);

alpha_2     = 1 - 0.15*(cd - diam)/diam;

if alpha_2 > 1.0
    alpha_2 = 1.0;
elseif alpha_2 < 0.7
    alpha_2 = 0.7;
end

fctk_0_05   = 0.7*fctm;
fctd        = fctk_0_05/gamma_c;
fbd         = 2.25*fctd*neta_1*neta_2;
lb_rqd      = (diam/4)*(sigma_sd/fbd);
lb_min      = max ([0.3*lb_rqd, 10*diam, 100]);
lbd         = max ([alpha_1*alpha_2*alpha_3*alpha_4*alpha_5*lb_rqd, lb_min]);

taub        = (diam*sigma_sd)/(4*lbd);