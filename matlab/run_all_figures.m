function run_all_figures(which_figs)
%RUN_ALL_FIGURES  Regenerate the figures of the paper from the data of this repository.
%
%   run_all_figures            all 17 figures
%   run_all_figures([1 5 12])  only the listed figures
%
%   Figures are written to  <repo>/figures/figNN_*.png  (300 dpi) and  .pdf  (vector).
%   Only base MATLAB is required (tested with R2026b); no toolbox is used.
here = fileparts(mfilename('fullpath')); addpath(here);
list = {'make_fig01_bh_law','make_fig02_excitations','make_fig03_kettunen_forsman','make_fig04_ph_vs_exact', ...
        'make_fig05_team10_geometry','make_fig06_team10_mesh','make_fig07_airgap_refinement','make_fig08_team10_probes', ...
        'make_fig09_layers','make_fig10_team10_layers','make_fig11_laminated_ring_mesh','make_fig12_laminated_ring_flux', ...
        'make_fig13_laminated_ring_deviation','make_fig14_ring_energy_balance','make_fig15_ring_dissipation', ...
        'make_fig16_ring_solution','make_fig17_ring_step_control'};
if nargin < 1, which_figs = 1:numel(list); end
w = warning('off', 'MATLAB:print:ContentTypeImageSuggested');
cleanupObj = onCleanup(@() warning(w)); %#ok<NASGU>
for k = which_figs
  t0 = tic;
  feval(list{k});
  close all;
  fprintf('Figure %2d  %-40s  %.1f s\n', k, list{k}, toc(t0));
end
reset(groot);   % restore MATLAB default graphics settings changed by maat_setup
end
