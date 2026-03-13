function [eps_beta] = tm_get_eps_beta_bilinear(sigma_s, fs, ft, epsi_sy, Es, Esh, taub0, taub1, diam, srm)

arguments (Input)
    sigma_s     (1,1) double
    fs          (1,1) double
    ft          (1,1) double
    epsi_sy     (1,1) double
    Es          (1,1) double
    Esh         (1,1) double
    taub0       (1,1) double
    taub1       (1,1) double
    diam        (1,1) double
    srm         (1,1) double
end

arguments (Output)
    eps_beta   (1,:) double
    
end


    if sigma_s <= fs
        % Pour sigmas ≤ fs
        eps_beta = sigma_s/Es - (taub0*srm)/(Es*diam);
        
    elseif sigma_s <= (fs + (2*taub1*srm)/diam)
        % Pour fsy ≤ sigma_s ≤ (fsy + (2*kb_total*taub1*srm)/diam)
        eps_beta = (((sigma_s-fs)^2)*diam)/(4*Esh*taub1*srm)*(1-(Esh*taub0)/(Es*taub1)) ...
                + (((sigma_s-fs)/Es)*taub0/taub1 + (epsi_sy- (taub0*srm)/(Es*diam)));
        
     elseif sigma_s <= ft
        % Pour (fsy + (2*kb_total*taub1*srm)/diam) ≤ sigma_s ≤ fsu
        eps_beta = (sigma_s-fs)/Esh + (epsi_sy-((taub1*srm)/(Esh*diam)));
    end



end




