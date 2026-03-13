function this = tm_get_eps_beta(this)

arguments (Input)
    this (1,1) struct
end

arguments (Output)
    this (1,1) struct
end

Internal = this.Internal;

% Constitutive law
Constitutive_Law = Internal.Materials.Reinforcements.ConstitutiveLaw;

diam    = Internal.Geometry.Reinforcements.diam;
srm     = Internal.Geometry.Reinforcements.srm;

%taub0_m  = Internal.Materials.Core.taub0_m;
%taub0_d  = Internal.Materials.Core.taub0_d;
%taub1_m  = Internal.Materials.Core.taub1_m;
%taub1_d  = Internal.Materials.Core.taub1_d;
%taub0     = Internal.Materials.Core.taub0;
%taub1     = Internal.Materials.Core.taub1;
taub0     = Internal.Geometry.Reinforcements.taub0;
taub1     = Internal.Geometry.Reinforcements.taub1;

ftd     = Internal.Materials.Reinforcements.ftd;
fsd     = Internal.Materials.Reinforcements.fsd;
epsi_ud = Internal.Materials.Reinforcements.epsi_ud;
epsi_yd = Internal.Materials.Reinforcements.epsi_yd;
Esh_d = (Internal.Materials.Reinforcements.ftd - Internal.Materials.Reinforcements.fsd) / (Internal.Materials.Reinforcements.epsi_ud - Internal.Materials.Reinforcements.epsi_yd);
Es      = Internal.Materials.Reinforcements.Es;

ftm    = Internal.Materials.Reinforcements.ftm;
fsm    = Internal.Materials.Reinforcements.fsm;
epsi_um = Internal.Materials.Reinforcements.epsi_um;
epsi_ym = Internal.Materials.Reinforcements.epsi_ym;
Esh_m = (Internal.Materials.Reinforcements.ftm - Internal.Materials.Reinforcements.fsm) / (Internal.Materials.Reinforcements.epsi_um - Internal.Materials.Reinforcements.epsi_ym);

switch lower(Constitutive_Law)

    case 'bilinear'

        % Min value
        sigma_s_min  = tm_get_bilinear(epsi_ud,ftd,fsd,epsi_ud,epsi_yd);
        %eps_beta_min = tm_get_eps_beta_bilinear(sigma_s_min, fsd, ftd, epsi_yd, Es, Esh_d, taub0_d, taub1_d, diam, srm);
        eps_beta_min = tm_get_eps_beta_bilinear(sigma_s_min, fsd, ftd, epsi_yd, Es, Esh_d, taub0, taub1, diam, srm);

        % Max value
        sigma_s_max  = tm_get_bilinear(epsi_ym,ftm,fsm,epsi_um,epsi_ym);
        %eps_beta_max = tm_get_eps_beta_bilinear(sigma_s_max, fsm, ftm, epsi_ym, Es, Esh_m, taub0_m, taub1_m, diam, srm);
        eps_beta_max = tm_get_eps_beta_bilinear(sigma_s_max, fsm, ftm, epsi_ym, Es, Esh_m, taub0, taub1, diam, srm);

    
    
    case 'hot rolled'
           
        % Min value
        sigma_s_min  = tm_get_hot_rolled(epsi_ud, ftd, fsd, epsi_ud, epsi_yd,0.0245, 0.1165, 1.019858734);
        %eps_beta_min = tm_get_eps_beta_hot_rolled(sigma_s_min, fsd, ftd, epsi_yd, epsi_ud, Es, taub0_d, taub1_d, diam, srm, 0.0245, 0.1165, 1.019858734);
        eps_beta_min = tm_get_eps_beta_hot_rolled(sigma_s_min, fsd, ftd, epsi_yd, epsi_ud, Es, taub0, taub1, diam, srm, 0.0245, 0.1165, 1.019858734);
    

        % Max value
        sigma_s_max  = tm_get_hot_rolled(epsi_ym, ftm, fsm, epsi_um, epsi_ym,0.0245, 0.1165, 1.019858734);
        %eps_beta_max = tm_get_eps_beta_hot_rolled(sigma_s_max, fsm, ftm, epsi_ym, epsi_um, Es, taub0_m, taub1_m, diam, srm, 0.0245, 0.1165, 1.019858734);
        eps_beta_max = tm_get_eps_beta_hot_rolled(sigma_s_max, fsm, ftm, epsi_ym, epsi_um, Es, taub0, taub1, diam, srm, 0.0245, 0.1165, 1.019858734);
   
    case 'cold worked'

        % Min value
        sigma_s_min  = tm_get_cold_worked(epsi_ud, ftd, fsd, epsi_ud, epsi_yd, 0.002);
        %eps_beta_min = tm_get_eps_beta_cold_worked(sigma_s_min, fsd, ftd, epsi_ud, Es, taub0_d, taub1_d, diam, srm, 0.002);
        eps_beta_min = tm_get_eps_beta_cold_worked(sigma_s_min, fsd, ftd, epsi_ud, Es, taub0, taub1, diam, srm, 0.002);

        % Max value
        sigma_s_max  = tm_get_cold_worked(epsi_ym, ftm, fsm, epsi_um, epsi_ym, 0.002);
        %eps_beta_max = tm_get_eps_beta_cold_worked(sigma_s_max, fsm, ftm, epsi_um, Es, taub0_m, taub1_m, diam, srm, 0.002);
        eps_beta_max = tm_get_eps_beta_cold_worked(sigma_s_max, fsm, ftm, epsi_um, Es, taub0, taub1, diam, srm, 0.002);

    otherwise

        error("This constitutive law is not supported.")

end


this.Internal.Materials.Reinforcements.sigma_s_min = sigma_s_min;
this.Internal.Materials.Reinforcements.sigma_s_max = sigma_s_max;
this.Internal.Materials.Reinforcements.eps_beta_min = eps_beta_min;
this.Internal.Materials.Reinforcements.eps_beta_max = eps_beta_max;
end