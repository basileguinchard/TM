function tm_saveAppend(fileName,structVar,structVal,currentRes,folder)
%-------------------------------------------------------------------------------
% Name:           saveAppend
%
% Args:           
%  (1):           fileName   : file name
%  (2):           structVar  : fields of the structure
%  (3):           structVal  : value of the structure
%  (4):           currentRes : Results structure array
%
% Purpose:        append the current results to a result file (.mat and .json)
%-------------------------------------------------------------------------------

arguments
    fileName   (1,:) char 
    structVar  (1,:) cell  
    structVal  (1,:) cell  
    currentRes
    folder     (1,:) char = 'results'
end

path = tm_rootPath;
path = fullfile(path,'Matlab');

% Add .mat if not exist
if ~contains(fileName,'.mat')
    fileNameMat = [fileName '.mat'];
end

% Load existing data if available, otherwise initialize empty
fileNameMat = fullfile(path,folder,fileNameMat);

if isfile(fileNameMat)
    load(fileNameMat);
else
    Results = struct([]);
end

Results = tm_appendToStruct(Results,structVar,structVal,currentRes);

save(fileNameMat, "Results");

try
    tm_createJSON(fileName,Results,folder);
end

end