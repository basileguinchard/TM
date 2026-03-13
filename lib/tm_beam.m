function Y = tm_beam(X,P)
%TM_BEAM Summary of this function goes here
%   Detailed explanation goes here
arguments (Input)
    X (:,:) double
    P 
end

arguments (Output)
    Y (:,:) double 
end

% Variables
l = X(:,1);
E = X(:,2); % MPa -> kPa

% Parameters
q = P.q;
h = P.h;
b = P.b;

uyMax = (5/32) * (q .* l.^4) ./ (E .* b .* h.^3);
MMax  = (1/8) * (q .* l.^2);

Y = [uyMax MMax];
end