function [eps_beta] = tm_get_eps_beta_cold_worked(sigma_s, fs, ft, epsi_u, Es, taub0, taub1, diam, srm, eps_pl_0_002)

arguments (Input)
    sigma_s         (1,1) double
    fs              (1,1) double
    ft              (1,1) double
    epsi_u          (1,1) double
    Es              (1,1) double
    taub0           (1,1) double
    taub1           (1,1) double
    diam            (1,1) double
    srm             (1,1) double
    eps_pl_0_002    (1,1) double
  
end

arguments (Output)
    eps_beta   (1,:) double
    
end
alpha = (log((epsi_u - ft/Es)/eps_pl_0_002)) / (log(ft/fs));
kc = fs/(eps_pl_0_002^(1/alpha));



   if sigma_s <= fs
        % Zone 1
        eps_beta = (sigma_s/Es) ...
           - (taub0*srm)/(Es*diam) ...
           + (diam/(2*taub0*srm)) * (1/((alpha+1)*(kc^alpha))) * ...
             ( sigma_s^(alpha+1) - (sigma_s - (2*taub0*srm)/diam)^(alpha+1) );
        
    elseif sigma_s <= fs + ((2*taub1*srm)/diam)
        % Zone 2
       
        eps_beta = ( diam/(4*Es*taub1*srm) ) * ...
             ( (sigma_s - fs)^2 * (1 - (taub0)/(taub1)) ...
               + (2*Es)/((alpha+1)*(kc^alpha)) * ...
                 ( sigma_s^(alpha+1) ...
                   - fs^(alpha+1)*(1 - (taub1)/(taub0)) ...
                   - ((taub1)/(taub0)) * ( fs + ((taub0)/(taub1))*(sigma_s - fs) - (2*taub0*srm)/diam )^(alpha+1) ) ) ...
             + ((taub0)/(taub1)) * ( (sigma_s/Es) - (fs/Es)*(1 - (taub1)/(taub0)) ) ...
             - (taub0*srm)/(Es*diam);
        
    else
        % Zone 3
        eps_beta = (sigma_s/Es) ...
           - (taub1*srm)/(Es*diam) ...
           + (diam/(2*taub1*srm)) * (1/((alpha+1)*(kc^alpha))) * ...
             ( sigma_s^(alpha+1) - (sigma_s - (2*taub1*srm)/diam)^(alpha+1) );
    end



end




