function this = tm_compute_alpha(this)

arguments (Input)
    this (1,1) struct
end

arguments (Output)
    this (1,1) struct
end

eps_2 = this.Internal.Materials.Core.epsi_c0;

beta = this.Internal.Geometry.Reinforcements.beta;
rho = this.Internal.Geometry.Reinforcements.rho;
fsd = this.Internal.Materials.Reinforcements.fsd;
fcd = this.Internal.Materials.Core.fcd;

% Compute eps_betaMin and eps_betaMax
this = tm_get_eps_beta(this);

eps_betaMin = this.Internal.Materials.Reinforcements.eps_beta_min;
eps_betaMax = this.Internal.Materials.Reinforcements.eps_beta_max;

alphaMin = @(x) tm_get_alpha(x, beta, eps_betaMin, eps_2);
alphaMax = @(x) tm_get_alpha(x, beta, eps_betaMax, eps_2);
alphaOpt = @(x) tm_get_alphaOpt(x, rho, fsd, fcd, beta);

alphaFun = @(x) [alphaMin(x) ; alphaMax(x); alphaOpt(x)];

this.Results.alphaFun = alphaFun;
end
