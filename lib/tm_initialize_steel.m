function this = tm_initialize_steel(userOPTS)

arguments (Input)
    userOPTS (1,1) struct
end

arguments (Output)
    this (1,1) struct
end

this.Type = userOPTS.Type;

% Steel characteristic yield limit
if isfield(userOPTS,'fsk')
    fsk = userOPTS.fsk;
else
    fsk = tm_get_fsk(userOPTS.Class);
end

% Steel mean yield limit
if isfield(userOPTS,'fsm')
    fsm = userOPTS.fsm;
else
    fsm = tm_get_fsm(userOPTS.Class);
end

% Steel characteristic traction value
if isfield(userOPTS,'ftk')
    ftk = userOPTS.ftk;
else
    ftk = tm_get_ftk(userOPTS.Class);
end

% Steel mean traction value
if isfield(userOPTS,'ftm')
    ftm = userOPTS.ftm;
else
    ftm = tm_get_ftm(userOPTS.Class);
end

% Steel characteristic ruputre strain
if isfield(userOPTS,'epsi_uk')
    epsi_uk = userOPTS.epsi_uk;
else
    epsi_uk = tm_get_epsi_uk(userOPTS.Class);
end

% Steel mean ruputre strain
if isfield(userOPTS,'epsi_um')
    epsi_um = userOPTS.epsi_um;
else
    epsi_um = tm_get_epsi_um(userOPTS.Class);
end

% Steel elastic modulus
if isfield(userOPTS,'Es')
    Es = userOPTS.Es;
else
    Es = tm_get_Es;
end


% Steel partial factor gamma_s
if isfield(userOPTS,'gamma_s')
    gamma_s = userOPTS.gamma_s;
else
    gamma_s = tm_get_gamma_s;
end

% Steel design value
fsd = tm_get_fsd(fsk,gamma_s);

% Steel tension design value
ftd = tm_get_ftd(ftk,gamma_s);

% Steel design rupture strain
epsi_ud = tm_get_epsi_ud(epsi_uk,gamma_s);

% Steel characteristic yield strain
epsi_yk = tm_get_epsi_yk(fsk,Es);

% Steel mean yield strain
epsi_ym = tm_get_epsi_ym(fsm,Es);

% Steel design yield strain
epsi_yd = tm_get_epsi_yd(fsd,Es);

% Constitutive law
constitutiveLaw = userOPTS.ConstitutiveLaw;


this.fsk             = fsk;
this.fsm             = fsm;
this.ftk             = ftk;
this.ftm             = ftm;
this.epsi_um         = epsi_um;
this.epsi_uk         = epsi_uk;
this.epsi_ud         = epsi_ud;
this.Es              = Es;
this.gamma_s         = gamma_s;
this.fsd             = fsd;
this.ftd             = ftd;
this.epsi_yk         = epsi_yk;
this.epsi_ym         = epsi_ym;
this.epsi_yd         = epsi_yd;
this.ConstitutiveLaw = constitutiveLaw;
end