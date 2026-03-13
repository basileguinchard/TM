function s = tm_createJSON(fileName,data,folder)

arguments
    fileName   (1,:) char 
    data
    folder     (1,:) char = '2_MATLAB'
end

if ~contains(fileName,'.json')
    fileName = [fileName '.json'];
end

path = tm_rootPath;
path = fullfile(path,'Matlab');
fileName = fullfile(path,folder,fileName);

s = jsonencode(data);
fileID = fopen(fileName,'w');
fprintf(fileID,s);
fclose(fileID);
end