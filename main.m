clear
clc
tm_addPath





% for s = [150,175,200]
%     for nuance = {'b500b' 'b500c'}
%         for c = [30 35 40]
%             for fr = [0 1]
%                 for fck = [30 40 50] 
%                     for bw = [150 200 300]
% 
%                         res.alpha = 0;
%                         res.eps_x = 0;
% 
%                         tm_saveAppend('Results',{'s' 'nuance' 'c' 'fr' 'fck' 'bw'},{s nuance{1} c fr fck bw},res)
% 
%                     end
%                 end
%             end
%         end
%     end
% end
% 
% 
% load("results\Results.mat")






OPTS.Materials.Core.Type     = 'Concrete';
%OPTS.Materials.Core.Class   = 'C12/15';
OPTS.Materials.Core.fck      = 50;
%OPTS.Materials.Core.TauModel = 'sia_262_2025';
%OPTS.kcp                     = 1;
%OPTS.sigma_sd                =435;


OPTS.Materials.Reinforcements.Type = 'Steel';
%OPTS.Materials.Reinforcements.Class = 'B500C';
OPTS.Materials.Reinforcements.ConstitutiveLaw = 'bilinear';
OPTS.Materials.Reinforcements.Es = 200000;
OPTS.Materials.Reinforcements.fsm = 550;
OPTS.Materials.Reinforcements.ftm = 710;
OPTS.Materials.Reinforcements.fsk = 500;
OPTS.Materials.Reinforcements.ftk = 540;
OPTS.Materials.Reinforcements.epsi_uk = 5/100;
OPTS.Materials.Reinforcements.epsi_um = 5.5/100;

OPTS.Geometry.Reinforcements.diam = 12;
OPTS.Geometry.Reinforcements.cx = 75;
OPTS.Geometry.Reinforcements.cy = 30;
OPTS.Geometry.Reinforcements.s = 150;
OPTS.Geometry.Reinforcements.fr = 0.057;
OPTS.Geometry.Reinforcements.rho = 0.0075;
OPTS.Geometry.Reinforcements.beta = 90;
OPTS.Geometry.Reinforcements.srm = 200;

% OPTS.Geometry.Reinforcements.TauModel   = 'sia_262_2025';
% OPTS.Geometry.Reinforcements.kcp        = 1;
% OPTS.Geometry.Reinforcements.sigma_sd   = 435;


% OPTS.Geometry.Reinforcements.TauModel   = 'sia_269_2_2011';
% OPTS.Geometry.Reinforcements.fr = 0.057;


% OPTS.Geometry.Reinforcements.TauModel   = 'model_code_2020';
% OPTS.Geometry.Reinforcements.sigma_sd   = 435;
% OPTS.Geometry.Reinforcements.ktcPO      = 1;
% OPTS.Geometry.Reinforcements.kbeb       = 0;
% OPTS.Geometry.Reinforcements.ptr        = 0;
% OPTS.Geometry.Reinforcements.ktcSP      = 1;
% OPTS.Geometry.Reinforcements.alpha_3    = 0;


OPTS.Geometry.Reinforcements.TauModel   = 'eurocode_2';
OPTS.Geometry.Reinforcements.sigma_sd   = 435;
OPTS.Geometry.Reinforcements.neta_1     = 1;
OPTS.Geometry.Reinforcements.neta_2     = 1;
OPTS.Geometry.Reinforcements.alpha_1    = 1;
OPTS.Geometry.Reinforcements.alpha_2    = 0.85;
OPTS.Geometry.Reinforcements.alpha_3    = 1;
OPTS.Geometry.Reinforcements.alpha_4    = 1;
OPTS.Geometry.Reinforcements.alpha_5    = 1;

this = tm_initialize(OPTS);

eps_x = linspace(-1.5,3,100)/1000;
alpha = this.Results.alphaFun(eps_x);
plot(eps_x,alpha)

%save('alpha_phi12_hot_rolled_model_code_2020_fck50_cy_20_kbeb15.mat', 'alpha', 'eps_x');


% filename = sprintf( ...
%     ['alpha_phi%d_%s_%s_fck%d_' ...
%      'cy%d_s%d_srm%d_rho%.3f_beta%d_' ...
%      'fsk%d_ftk%d_epsum%.3f.mat'], ...
%     OPTS.Geometry.Reinforcements.diam, ...
%     strrep(OPTS.Materials.Reinforcements.ConstitutiveLaw,' ','_'), ...
%     OPTS.Geometry.Reinforcements.TauModel, ...
%     OPTS.Materials.Core.fck, ...
%     OPTS.Geometry.Reinforcements.cy, ...
%     OPTS.Geometry.Reinforcements.s, ...
%     OPTS.Geometry.Reinforcements.srm, ...
%     OPTS.Geometry.Reinforcements.rho, ...
%     OPTS.Geometry.Reinforcements.beta, ...   % <-- beta ENTIER (90)
%     OPTS.Materials.Reinforcements.fsk, ...
%     OPTS.Materials.Reinforcements.ftk, ...
%     OPTS.Materials.Reinforcements.epsi_um);
% 
% if ~exist('results','dir')
%     mkdir('results')
% end
% 
% save(fullfile('results', filename), 'alpha', 'eps_x', 'OPTS', 'this');
% fprintf('Saved in results/: %s\n', filename);
