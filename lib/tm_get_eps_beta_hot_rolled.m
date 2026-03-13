function [eps_beta] = tm_get_eps_beta_hot_rolled(sigma_s, fs, ft, epsi_sy, epsi_u, Es, taub0, taub1, diam, srm, ka, kb, kc)

arguments (Input)
    sigma_s     (1,1) double
    fs          (1,1) double
    ft          (1,1) double
    epsi_sy     (1,1) double
    epsi_u     (1,1) double
    Es          (1,1) double
    taub0       (1,1) double
    taub1       (1,1) double
    diam        (1,1) double
    srm         (1,1) double
    ka          (1,1) double
    kb          (1,1) double
    kc          (1,1) double
end

arguments (Output)
    eps_beta   (1,:) double
    
end
eps_sh = kb + ka*log((kc-1)/kc);
alpha = ka* abs((eps_sh - epsi_u)/(eps_sh-kb));



   if sigma_s <= fs
        % Zone 1
        eps_beta = sigma_s/Es - (taub0*srm)/(Es*diam);
        
    elseif sigma_s <= fs + ((2*taub1*srm)/diam)
        % Zone 2
        x_star  = ((sigma_s - fs)*diam)/(4*taub1);
        z1 = 1 - ((sigma_s - fs)/(kc*(ft - fs)));
        
        term1 = (diam/(2*taub1*srm)) * ...
                ( eps_sh*(sigma_s - fs) + kc*(ft - fs)*alpha*(1 + z1*(log(z1)-1)) );
        
        term2 = ((srm - 2*x_star)/srm) * ( epsi_sy - ((taub0*(srm - 2*x_star))/(Es*diam)) );
        
        eps_beta = term1 + term2;
        
    else
        % Zone 3
        z1 = 1 - ((sigma_s - fs)/(kc*(ft - fs)));
        z2 = 1 - ((sigma_s - fs - (2*taub1*srm)/diam)/(kc*(ft - fs)));
        
        eps_beta = eps_sh - (diam/(2*taub1*srm)) * kc*(ft - fs)*alpha * ...
                 ( z2*(log(z2)-1) - z1*(log(z1)-1) );
    end



end




