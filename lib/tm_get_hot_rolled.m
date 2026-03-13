function [y,Es] = tm_get_hot_rolled(x,ft,fs,eps_u,eps_y, ka, kb, kc)

arguments (Input)
    x       (1,:) double
    ft      (1,1) double
    fs      (1,1) double
    eps_u   (1,1) double
    eps_y   (1,1) double
    ka      (1,1) double
    kb      (1,1) double
    kc      (1,1) double
end

arguments (Output)
    y   (1,:) double
    Es  (1,1) double
end

Es  = fs/eps_y;

if kc <= 1
    error ('kc doit être > (ln(kc-1)/kc) sinon non défini');
end
eps_sh = kb + ka*log((kc-1)/kc);
alpha = ka* ((eps_sh - eps_u)/(eps_sh-kb));

y = zeros(size(x));

idx1 = (x > 0) & (x <= eps_y);
idx2 = (x > eps_y)& (x <= eps_sh);
idx3 = (x > eps_sh) & (x <= eps_u);

y(idx1) = Es.*x(idx1);
y(idx2) = fs;
y(idx3) = fs + (ft - fs) .* kc .* (1 - exp((eps_sh - x(idx3))./alpha));
end


     



