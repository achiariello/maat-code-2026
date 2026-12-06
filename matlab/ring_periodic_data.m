function R = ring_periodic_data()
%RING_PERIODIC_DATA  Load the periodic test of the saturating ring (Figures 14-17).
%
%   R.T       period (ms)
%   R.names   run labels (1..10): PH fixed T/40, T/80, PH Newton rule, PH step doubling
%             1e-2/1e-3/1e-4, Gear-2 T/40, T/80, T/160, T/320
%   R.ref     reference (ode15s) [t_ms, I_A, D_J, ...]
%   R.run{k}  run k: [t_ms, I_A, Pjoule_W, D_J, cumulative balance residual_J, dt_ms, Mz, eI, eD]
%               eI = |I - I_ref|/I_pk, eD = |D - D_ref|/D_ref (pointwise, interpolated on the run's time grid)
%   R.stats   table: steps, Newton solves, rejected steps, wall time, max |balance|, errors (current error: after 2T)
%   R.col     colours (struct with palette of the paper figures)
P = maat_setup(); D = fullfile(P.data,'ring_periodic');
R.T = 20;   % ms (f = 50 Hz)
R.names = {'PH fixed T/40','PH fixed T/80','PH Newton rule','PH SD 1e-2','PH SD 1e-3','PH SD 1e-4', ...
           'Gear-2 T/40','Gear-2 T/80','Gear-2 T/160','Gear-2 T/320'};
R.ref = maat_read(fullfile(D,'ring_per_ref.csv'));
R.run = cell(1,10);
for k = 1:10, R.run{k} = maat_read(fullfile(D, sprintf('ring_per_run%02d.csv',k))); end
R.stats = readtable(fullfile(D,'ring_per_stats.csv'));
c.ink = [0.098 0.098 0.098]; c.ink2 = [0.4 0.4 0.4]; c.axis = [0.76 0.76 0.76];
c.blue = [0.145 0.490 0.878]; c.orange = [0.957 0.447 0.188]; c.aqua = [0 0.722 0.580]; c.violet = [0.416 0.298 0.886];
c.G2 = {[0.976 0.706 0.561],[0.965 0.584 0.376],[0.957 0.447 0.188],[0.722 0.278 0.059]};   % Gear-2 runs 7..10
c.PH = {c.blue,[0.416 0.671 0.945],c.violet,[0.616 0.784 0.969],c.aqua,[0.059 0.290 0.588]}; % PH runs 1..6
R.col = c;
end
