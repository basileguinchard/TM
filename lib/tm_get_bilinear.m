function [y,Es,Esh] = tm_get_bilinear(x,ft,fs,eps_u,eps_y,direction)

arguments (Input)
    x     (1,:) double
    ft    (1,1) double
    fs    (1,1) double
    eps_u (1,1) double
    eps_y (1,1) double
    direction (1,:) char {mustBeMember(direction,{'eps-sigma' 'sigma-eps'})} = 'eps-sigma'
end

arguments (Output)
    y   (1,:) double
    Es  (1,1) double
    Esh (1,1) double
end

Es  = fs/eps_y;
Esh = (ft - fs) / (eps_u - eps_y);
y   = zeros(1,numel(x));

switch lower(direction)

    case 'eps-sigma'


        elas = Es .* x;
        plas = fs + Esh .* (x - eps_y);

        idxElas = x >= 0 & x < eps_y;
        idxPlas = x >= eps_y & x <= eps_u;

        y(idxElas) = elas(idxElas);
        y(idxPlas) = plas(idxPlas);

    case 'sigma-eps'



end



end
