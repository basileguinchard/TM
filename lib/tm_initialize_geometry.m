function this = tm_initialize_geometry(userOPTS)

arguments (Input)
    userOPTS (1,1) struct
end

arguments (Output)
    this (1,1) struct
end

%nR = numel(userOPTS.Reinforcements);


% Geometry
if isfield(userOPTS.Reinforcements,'beta')
    beta = userOPTS.Reinforcements.beta;
else
   error("Stirrup inclinaison (beta) is missing.")
end

if isfield(userOPTS.Reinforcements,'diam')
    diam = userOPTS.Reinforcements.diam;
else
   error("Steel diameter is missing.")
end
 
if isfield(userOPTS.Reinforcements,'cx')
    cx = userOPTS.Reinforcements.cx;
else
   error("Concrete cover thickness is missing.")
end

if isfield(userOPTS.Reinforcements,'cy')
    cy = userOPTS.Reinforcements.cy;
else
   error("Concrete cover thickness is missing.")
end
if isfield(userOPTS.Reinforcements,'s')
    s = userOPTS.Reinforcements.s;
else
   error("Steel bar spacing is missing.")
end
  
if isfield(userOPTS.Reinforcements,'fr')
    fr = userOPTS.Reinforcements.fr;
else
   error("Relative rib area is missing.")
end

if isfield(userOPTS.Reinforcements,'rho')
    rho = userOPTS.Reinforcements.rho;
else
   error("Geometrical reinforcement ratio is missing.")
end

if isfield(userOPTS.Reinforcements,'srm')
    srm = userOPTS.Reinforcements.srm;
else
   error("Crack spacing is missing.")
end

% Bond strength reduction factor related to concrete cover thickness
%kb_c = min(0.5 + 0.5*cy/diam,1);

% Bond strength reduction factor related to reduced bar spacing
%kb_s = min((s-diam)/(5*diam),1);

% Bond strength reduction factor related to relative rib area
%kb_fr = min(0.55 + 8*fr, 1);  

% Final bond strength reduction factor
%kb_total = kb_c*kb_s*kb_fr;

% Average bond stress before onset of yielding
taub    = tm_get_taub(userOPTS);
% Average bond stress after onset of yielding
taub1   = taub/2;

this.Reinforcements.diam        = diam;
this.Reinforcements.cx          = cx;
this.Reinforcements.cy          = cy;
this.Reinforcements.s           = s;
this.Reinforcements.fr          = fr;
this.Reinforcements.rho         = rho;
this.Reinforcements.beta        = beta;
this.Reinforcements.srm         = srm;
%this.Reinforcements.kb_c        = kb_c;
%this.Reinforcements.kb_s        = kb_s;
%this.Reinforcements.kb_fr       = kb_fr;
%this.Reinforcements.kb_total    = kb_total;
this.Reinforcements.taub0       = taub;
this.Reinforcements.taub1       = taub1;