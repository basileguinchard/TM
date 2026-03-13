function this = tm_initialize_concrete(userOPTS)

arguments (Input)
    userOPTS (1,1) struct
end

arguments (Output)
    this (1,1) struct
end

this.Type = userOPTS.Type;

% Concrete characteristic value
if isfield(userOPTS,'fck')
    fck = userOPTS.fck;
else
    fck = tm_get_fck(userOPTS.Class);
end
% Concrete mean traction value
if isfield(userOPTS,'fctm')
    fctm = userOPTS.fctm;
else
    fctm = tm_get_fctm(fck);
end
% Concrete characteristic traction value
if isfield(userOPTS,'fctk')
    fctk = userOPTS.fctk;
else
    fctk = tm_get_fctk(fctm);
end

% Concrete mean value
if isfield(userOPTS,'fcm')
    fcm = userOPTS.fcm;
else
    fcm = fck + 8;
end

% Concrete partial factor gamma_c
if isfield(userOPTS,'gamma_c')
    gamma_c = userOPTS.gamma_c;
else
    gamma_c = tm_get_gamma_c;
end

% Concrete partial factor eta_fc
if isfield(userOPTS,'eta_fc')
    eta_fc = userOPTS.eta_fc;
else
    eta_fc = tm_get_eta_fc(fck);
end

% Concrete partial factor eta_t
if isfield(userOPTS,'eta_t')
    eta_t = userOPTS.eta_t;
else
    eta_t = tm_get_eta_t;
end

% Concrete elastic modulus
if isfield(userOPTS,'Ec')
    Ec = userOPTS.Ec;
else
    Ec = tm_get_Ec(fcm);
end

% Concrete spécifique allongement de dimentionnement
if isfield(userOPTS,'epsi_c1d')
    epsi_c1d = userOPTS.epsi_c1d;
else
    epsi_c1d = -2/1000;
end

% Concrete spécifique allongement de dimentionnement raffiné
if isfield(userOPTS,'epsi_c0')
    epsi_c0 = userOPTS.epsi_c0;
else
    epsi_c0 = tm_get_epsi_c0(fcm);
end


% Concrete design value
fcd = tm_get_fcd(fck,gamma_c,eta_fc,eta_t);

% Concrete design traction value
if isfield(userOPTS,'fctd')
    fctd = userOPTS.fctd;
else
    fctd = tm_get_fctd(fctk, gamma_c);
end

% Average bond stress before onset of yielding
%taub    = tm_get_taub(userOPTS);
%taub0_m = 2*fctm;
%taub0_k = 2*fctk;
%taub0_d = 2*fctd;


% Average bond stress after onset of yielding
%taub1_m = taub0_m/2;
%taub1_k = taub0_k/2;
%taub1_d = taub0_d/2;
%taub1   = taub/2;


this.fck       = fck;
this.fcm       = fcm;
this.gamma_c   = gamma_c;
this.eta_fc    = eta_fc;
this.eta_t     = eta_t;
this.fcd       = fcd;
this.Ec        = Ec; 
this.epsi_c1d  = epsi_c1d;
this.epsi_c0   = epsi_c0;
this.fctk      = fctk;
this.fctm      = fctm;
this.fctd      = fctd;
%this.taub0_m   = taub0_m;
%this.taub0_k   = taub0_k;
%this.taub0_d   = taub0_d;
%this.taub1_m   = taub1_m;
%this.taub1_k   = taub1_k;
%this.taub1_d   = taub1_d;
%this.fctd      = fctd;
%this.taub0     = taub;
%this.taub1     = taub1;
end
