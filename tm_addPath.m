function tm_addPath
%-------------------------------------------------------------------------------
% Name:          addPath
%
% Purpose:       Add the folder 'lib' and 'models' to the current MATLAB
%                path
%-------------------------------------------------------------------------------
p = tm_rootPath;
p = fullfile(p,'Matlab');

addpath(genpath(p))

toRemove = fullfile(p,'archives');

rmpath(genpath(toRemove))
end