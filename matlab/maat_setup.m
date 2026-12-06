function P = maat_setup()
%MAAT_SETUP  Paths and plotting defaults shared by all make_figNN scripts.
%
%   P = MAAT_SETUP() returns a struct with
%       P.root     repository root
%       P.data     data folder
%       P.figs     output folder for the generated figures
%   and sets the default font/line style used for the paper figures.
here   = fileparts(mfilename('fullpath'));
P.root = fileparts(here);
P.data = fullfile(P.root, 'data');
P.figs = fullfile(P.root, 'figures');
if ~exist(P.figs, 'dir'), mkdir(P.figs); end
addpath(here, fullfile(here, 'tools'));
set(groot, 'DefaultAxesFontSize', 8, 'DefaultTextFontSize', 8, ...
    'DefaultAxesLineWidth', 0.6, 'DefaultLineLineWidth', 1.0, ...
    'DefaultAxesBox', 'on', 'DefaultAxesTickDir', 'in', ...
    'DefaultAxesFontName', 'Helvetica', 'DefaultTextFontName', 'Helvetica', ...
    'DefaultAxesTickLabelInterpreter', 'latex', 'DefaultTextInterpreter', 'latex', ...
    'DefaultLegendInterpreter', 'latex');
end
