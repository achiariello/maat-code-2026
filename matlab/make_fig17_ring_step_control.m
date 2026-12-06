function make_fig17_ring_step_control()
%MAKE_FIG17_RING_STEP_CONTROL  Figure 17: step control and cost for the saturating ring.
%   (a) accepted steps of the PH runs with a variable step, (b) largest error of the current against
%   the number of Newton solves, (c) error of the dissipated energy at 10T against the number of solves.
%   Data: data/ring_periodic/ring_per_run*.csv, ring_per_stats.csv
P = maat_setup(); R = ring_periodic_data(); c = R.col; T = R.T; S = R.stats;
fig = figure('Units','inches','Position',[1 1 5.35 4.3],'Color','w');
tl = tiledlayout(2,2,'TileSpacing','compact','Padding','compact');
ax = nexttile([1 2]); hold(ax,'on'); grid(ax,'on'); ax.GridColor = [.9 .9 .9]; ax.GridAlpha = 1; ax.YScale = 'log';
lab = {3,'PH Newton rule'; 4,'PH SD 1e-2'; 5,'PH SD 1e-3'; 6,'PH SD 1e-4'};
for q = 1:4
  k = lab{q,1}; r = R.run{k}; semilogy(ax, r(2:end,1)/T, r(2:end,6), 'Color', c.PH{k}, 'LineWidth', 0.74, 'DisplayName', lab{q,2});
end
xlim(ax,[0 10]); xlabel(ax,'$t/T$'); ylabel(ax,'accepted step [ms]'); maat_title(ax,'(a) Step-size history');
legend(ax,'Location','southeast','NumColumns',4,'Box','off','FontSize',5.3);
s = S.newton_solves; eI = S.max_err_current_after_2T; eD = S.err_D_end;
bx = nexttile; hold(bx,'on'); grid(bx,'on'); bx.GridColor = [.9 .9 .9]; bx.GridAlpha = 1;
plot_cost(bx, s, eI, c, true);
xlabel(bx,'Newton solves'); ylabel(bx,'max $|I-I_{ref}|/I_{pk}$'); maat_title(bx,'(b) Current error vs. cost');
legend(bx,'Location','northeast','Box','off','FontSize',4.8);
cx = nexttile; hold(cx,'on'); grid(cx,'on'); cx.GridColor = [.9 .9 .9]; cx.GridAlpha = 1;
plot_cost(cx, s, eD, c, false);
xlabel(cx,'Newton solves'); ylabel(cx,'$|D-D_{ref}|/D_{ref}$ at $10T$'); maat_title(cx,'(c) Dissipated-energy error vs. cost');
for l_ = findall(fig,'Type','legend').', l_.ItemTokenSize = [14 8]; end
for a_ = findall(fig,'Type','axes').', a_.XMinorGrid = 'off'; a_.YMinorGrid = 'off'; end
maat_save(fig, P, 'fig17_ring_step_control');
end

function plot_cost(ax, s, e, c, withLegend)
grp = {[1 2], c.blue, 's', 'PH fixed'; 3, c.violet, 'd', 'PH Newton rule'; [4 5 6], c.aqua, 'o', 'PH step doubling'};
for q = 1:3
  k = grp{q,1}; ls = '-'; if numel(k) == 1, ls = 'none'; end
  loglog(ax, s(k), e(k), 'LineStyle', ls, 'Color', grp{q,2}, 'Marker', grp{q,3}, 'MarkerSize', 4, 'MarkerFaceColor', grp{q,2}, ...
         'MarkerEdgeColor', 'w', 'LineWidth', 0.74, 'DisplayName', grp{q,4});
end
loglog(ax, s(7:10), e(7:10), '-o', 'Color', c.orange, 'MarkerSize', 4, 'MarkerFaceColor', c.orange, 'MarkerEdgeColor', 'w', 'LineWidth', 0.87, 'DisplayName', 'Gear-2');
set(ax,'XScale','log','YScale','log'); ax.XLim = [150 8000]; ax.XTick = [200 500 1000 2000 5000]; ax.XTickLabel = {'200','500','1000','2000','5000'}; ax.XMinorTick = 'off'; ax.XTickLabelRotation = 0;
if ~withLegend, legend(ax,'off'); end
end
