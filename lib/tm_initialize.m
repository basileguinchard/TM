function this = tm_initialize(userOPTS)

arguments (Input)
    userOPTS (1,1) struct
end

arguments (Output)
    this (1,1) struct
end

% Store user options
this.userOPTS = userOPTS;

% Make materials
this.Internal.Materials = tm_initialize_materials(this.userOPTS.Materials);
% Inject concrete properties into geometry options if not provided by user
if ~isfield(this.userOPTS.Geometry.Reinforcements,'fctm')
    this.userOPTS.Geometry.Reinforcements.fctm = this.Internal.Materials.Core.fctm;
end

if ~isfield(this.userOPTS.Geometry.Reinforcements,'fck')
    this.userOPTS.Geometry.Reinforcements.fck = this.Internal.Materials.Core.fck;
end

if ~isfield(this.userOPTS.Geometry.Reinforcements,'gamma_c')
    this.userOPTS.Geometry.Reinforcements.gamma_c = this.Internal.Materials.Core.gamma_c;
end

% Make geometry
this.Internal.Geometry = tm_initialize_geometry(this.userOPTS.Geometry);


% Start main computation
this = tm_compute_alpha(this);

end