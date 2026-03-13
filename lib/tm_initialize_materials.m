function this = tm_initialize_materials(userOPTS)

arguments (Input)
    userOPTS (1,1) struct
end

arguments (Output)
    this (1,1) struct
end


% Core
coreType = userOPTS.Core.Type;

switch lower(coreType)

    case 'concrete'

        this.Core = tm_initialize_concrete(userOPTS.Core);

    otherwise

        error("This material is not supported.")

end

% Reinforcments
%nR = numel(userOPTS.Reinforcements);


switch lower(userOPTS.Reinforcements.Type)

    case 'concrete'
    
        this.Reinforcements = tm_initialize_concrete(userOPTS.Reinforcements);
    
    case 'steel'
    
        this.Reinforcements = tm_initialize_steel(userOPTS.Reinforcements);
    
    otherwise
    
        error("This material is not supported.")

end




end