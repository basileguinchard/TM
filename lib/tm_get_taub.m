function taub = tm_get_taub(userOPTS)

arguments (Input)
    userOPTS (1,1) struct
end

arguments (Output)
    taub (1,1) double
end

model = lower(userOPTS.Reinforcements.TauModel);

switch model

    case 'sia_262_2025'

        diam        = userOPTS.Reinforcements.diam;
        cy          = userOPTS.Reinforcements.cy;
        cx          = userOPTS.Reinforcements.cx;
        s           = userOPTS.Reinforcements.s;
        kcp         = userOPTS.Reinforcements.kcp;
        fck         = userOPTS.Reinforcements.fck;
        sigma_sd    = userOPTS.Reinforcements.sigma_sd;
        taub        = tm_get_taub_sia_262_2025(diam,cy,cx,s,kcp,fck,sigma_sd);


    case 'sia_269_2_2011'
        diam    = userOPTS.Reinforcements.diam;
        cy      = userOPTS.Reinforcements.cy;
        cx      = userOPTS.Reinforcements.cx;
        s       = userOPTS.Reinforcements.s;
        fr      = userOPTS.Reinforcements.fr;
        fctm    = userOPTS.Reinforcements.fctm;
        taub    = tm_get_taub_sia_269_2_2011(diam,cy,cx,s,fr,fctm);

    case 'model_code_2020'
        diam        = userOPTS.Reinforcements.diam;
        cy          = userOPTS.Reinforcements.cy;
        cx          = userOPTS.Reinforcements.cx;
        s           = userOPTS.Reinforcements.s;
        fck         = userOPTS.Reinforcements.fck;
        sigma_sd    = userOPTS.Reinforcements.sigma_sd;
        ktcPO       = userOPTS.Reinforcements.ktcPO;
        kbeb        = userOPTS.Reinforcements.kbeb;
        gamma_c     = userOPTS.Reinforcements.gamma_c;
        alpha_3     = userOPTS.Reinforcements.alpha_3;
        ptr         = userOPTS.Reinforcements.ptr;
        ktcSP       = userOPTS.Reinforcements.ktcSP;
        taub        = tm_get_taub_model_code_2020(diam,cy,cx,s,fck, sigma_sd,ktcPO,kbeb,gamma_c,alpha_3,ptr,ktcSP);

    case 'eurocode_2'
        diam        = userOPTS.Reinforcements.diam;
        cy          = userOPTS.Reinforcements.cy;
        cx          = userOPTS.Reinforcements.cx;
        s           = userOPTS.Reinforcements.s;
        fctm        = userOPTS.Reinforcements.fctm;
        neta_1      = userOPTS.Reinforcements.neta_1;
        neta_2      = userOPTS.Reinforcements.neta_2;
        sigma_sd    = userOPTS.Reinforcements.sigma_sd;
        gamma_c     = userOPTS.Reinforcements.gamma_c;
        alpha_1     = userOPTS.Reinforcements.alpha_1;
        alpha_3     = userOPTS.Reinforcements.alpha_3;
        alpha_4     = userOPTS.Reinforcements.alpha_4;
        alpha_5     = userOPTS.Reinforcements.alpha_5;
        taub        = tm_get_taub_eurocode_2(diam,cy,cx,s,fctm,neta_1,neta_2,sigma_sd,gamma_c,alpha_1,alpha_3,alpha_4,alpha_5);


    otherwise

        error("Taub model should be 'sia_262_2025', 'sia_269_2_2011', 'model_code_2020', 'eurocode_2'")

end