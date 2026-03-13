clc; clear; uqlab; tm_addPath


% Define input
% opts.Marginals(1).Name    = 'L';
% opts.Marginals(1).Type    = 'Gaussian';
% opts.Marginals(1).Moments = [5 0.1*5]; % (m)
% 
% opts.Marginals(2).Name    = 'E';
% opts.Marginals(2).Type    = 'Lognormal';
% opts.Marginals(2).Moments = [30 4.5]*1e9 ; % (N/m^2)

opts.Marginals(1).Name       = 'L';
opts.Marginals(1).Type       = 'Uniform';
opts.Marginals(1).Parameters = [4.5 5.5]; % (m)

opts.Marginals(2).Name       = 'E';
opts.Marginals(2).Type       = 'Uniform';
opts.Marginals(2).Parameters = [27 32]*1e9 ; % (N/m^2)

Input = uq_createInput(opts,'-private');
clear opts

n = 10^5;
X = uq_getSample(Input,n);

%uq_display(Input)

% Define model
P.b = 0.15;
P.h = 0.3;
P.q = 12000;

opts.mFile        = 'tm_beam';
opts.Parameters   = P;
opts.isVectorized = 1;

Model = uq_createModel(opts,'-private');
clear opts

Y   = uq_evalModel(Model,X);
Y05 = quantile(Y,0.05);

tic
opts.Type             = 'Sensitivity';
opts.Method           = 'Sobol';
opts.Sobol.SampleSize = n;
opts.Input            = Input;
opts.Model            = Model;

Sobol = uq_createAnalysis(opts);
clear opts
uq_display(Sobol)
toc