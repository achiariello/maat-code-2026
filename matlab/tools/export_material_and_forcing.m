function export_material_and_forcing(root)
%EXPORT_MATERIAL_AND_FORCING  Write the material law and the excitations as CSV.
%
%   Regenerates
%     data/material/team10_bh_table.csv        27-point B-H table of the TEAM 10 steel
%     data/material/team10_bh_quadratic.csv    quadratic law above the table and saturation
%     data/forcing/ring_felix_Bz.csv           applied B_z(t) of the ring and of the FELIX brick
%     data/forcing/team10_coil_current.csv     coil current I(t) of TEAM Problem 10
%
%   The excitations are the analytic laws used in the simulations:
%     ring  : B_z(t) = 100 mT (1 - exp(-t/10 ms))      [Kettunen-Forsman]
%     FELIX : B_z(t) = 100 mT (1 - exp(-t/11.9 ms))
%     TEAM10: I(t)   = 5.64 A (1 - exp(-t/50 ms)), 162 turns
if nargin < 1, root = fileparts(fileparts(fileparts(mfilename('fullpath')))); end
% ---- material -----------------------------------------------------------
Ht = [0 16 30 54 93 143 191 210 222 233 247 258 272 289 313 342 377 433 509 648 933 1228 1934 2913 4993 7189 9423].';
Bt = [0 .0025 .005 .0125 .025 .05 .1 .2 .3 .4 .5 .6 .7 .8 .9 1.0 1.1 1.2 1.3 1.4 1.5 1.55 1.6 1.65 1.7 1.75 1.8].';
writetable(table(Ht, Bt, 'VariableNames', {'H_A_per_m','B_T'}), fullfile(root,'data','material','team10_bh_table.csv'));
% B(H) = mu0*H + a*H^2 + b*H + c  above the last table point (H > 9423 A/m),
% B(H) = mu0*H + Ms               above the vertex H* = -b/(2a)
writetable(table(-2.381e-10, 2.327e-5, 1.590, 2.16, 'VariableNames', {'a','b','c','Ms_T'}), ...
           fullfile(root,'data','material','team10_bh_quadratic.csv'));
% ---- excitations -----------------------------------------------------------
t = (0:0.025:50).';                                    % ms
Bring = 100*(1-exp(-t/10));   dBring = (100/10)*exp(-t/10);          % mT, T/s
Bfel  = 100*(1-exp(-t/11.9)); dBfel  = (100/11.9)*exp(-t/11.9);
writetable(table(t, Bring, dBring, Bfel, dBfel, 'VariableNames', ...
  {'t_ms','ring_Bz_mT','ring_dBzdt_T_per_s','felix_Bz_mT','felix_dBzdt_T_per_s'}), ...
  fullfile(root,'data','forcing','ring_felix_Bz.csv'));
t2 = (0:0.1:300).'; I = 5.64*(1-exp(-t2/50));
writetable(table(t2, I, 162*I, 'VariableNames', {'t_ms','I_A','ampere_turns_A'}), ...
  fullfile(root,'data','forcing','team10_coil_current.csv'));
end
