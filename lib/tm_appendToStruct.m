function Results = tm_appendToStruct(Results,structVar,structVal,currentRes)
%-------------------------------------------------------------------------------
% Name:           tm_appendToStruct
%
% Args:           
%  (1):           Results    : Current results (to be appended)
%  (2):           structVar  : fields of the structure
%  (3):           structVal  : value of the structure
%  (4):           currentRes : Results structure array
%
% Purpose:        append the current results to new structure
%-------------------------------------------------------------------------------

arguments
    Results  struct
    structVar  (1,:) cell  
    structVal  (1,:) cell  
    currentRes
end

% Build a new entry from structVar/structVal
newEntry = struct();
for i = 1:length(structVar)
    fieldName            = structVar{i};
    fieldValue           = structVal{i};
    newEntry.(fieldName) = fieldValue;
end

% Also store 'currentRes'
newEntry.Results = currentRes;

% Search for an existing entry that matches all field values
idxMatch = false(1, numel(Results)); 

for j = 1:numel(Results)
    isSame = true;
    for i = 1:length(structVar)
        fld = structVar{i};
        val = structVal{i};

        if ~isfield(Results(j), fld) || ~isequal(Results(j).(fld), val)
            isSame = false;
            break;
        end
    end
    idxMatch(j) = isSame;
end

% If there's a match, replace the first matching entry, else append
if any(idxMatch)
    % Replace the matching entry
    Results(idxMatch) = newEntry;

else
    % If no match found, append or initialize
    if isempty(Results)
        Results = newEntry;
    else
        Results(end+1) = newEntry;
    end
end

end