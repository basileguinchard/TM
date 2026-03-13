function p = tm_rootPath
%-------------------------------------------------------------------------------
% Name:          rootPath
%
% Purpose:       Add the folder 'lib' and 'models' to the current MATLAB
%                path
%-------------------------------------------------------------------------------
p = mfilename("fullpath");
p = strsplit(p,'\');
p = strjoin(p(1:end-2),'\');
end