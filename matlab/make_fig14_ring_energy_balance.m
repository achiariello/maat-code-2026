function make_fig14_ring_energy_balance()
%MAKE_FIG14_RING_ENERGY_BALANCE  Figure 14: cumulative energy balance of the saturating ring over ten periods.
%   (a) absolute value of the cumulative residual of the discrete balance, PH (T/40 and step doubling
%       1e-3) and Gear-2 (T/40 ... T/320); (b) largest residual against the number of Newton solves.
%   Data: data/ring_periodic/ring_per_run*.csv, ring_per_stats.csv
P = maat_setup(); R = ring_periodic_data(); c = R.col; T = R.T; S = R.stats;
fig = figure('Units','inches','Position',[1 1 5.35 2.45],'Color','w');
tl = tiledlayout(1,5,'TileSpacing','compact','Padding','compact');
ax = nexttile([1 3]); hold(ax,'on'); grid(ax,'on'); ax.GridColor = [.9 .9 .9]; ax.GridAlpha = 1; ax.YScale = 'log';
for k = 7:10, r = R.run{k}; semilogy(ax, r(:,1)/T, max(abs(r(:,5)),1e-13), 'Color', c.G2{k-6}, 'LineWidth', 0.93, 'DisplayName', R.names{k}); end
r = R.run{1}; semilogy(ax, r(:,1)/T, max(abs(r(:,5)),1e-13), '-',  'Color', c.PH{1}, 'LineWidth', 0.93, 'DisplayName', R.names{1});
r = R.run{5}; semilogy(ax, r(:,1)/T, max(abs(r(:,5)),1e-13), '--', 'Color', c.PH{5}, 'LineWidth', 0.93, 'DisplayName', 'PH SD 1e-3');
xlim(ax,[0 10]); ylim(ax,[1e-12 1e-2]); xlabel(ax,'$t/T$ (periods)'); ylabel(ax,'$|$cumulative energy-balance residual$|$ [J]');
maat_title(ax,'(a) Cumulative balance residual over 10 periods');
legend(ax,'Location','east','Box','off','FontSize',5.5);
text(ax,0.4,3e-7,{'PH: 1e-10 -- 2e-9 J','(Newton tolerance level)'},'Color',c.ink2,'FontSize',5.5,'VerticalAlignment','top');
plot(ax,[1.6 3.0],[2e-7 8e-10],'-','Color',c.axis,'LineWidth',0.6,'HandleVisibility','off');
bx = nexttile([1 2]); hold(bx,'on'); grid(bx,'on'); bx.GridColor = [.9 .9 .9]; bx.GridAlpha = 1;
g = 7:10;
loglog(bx, S.newton_solves(g), S.max_abs_balance_J(g), '-o', 'Color', c.orange, 'MarkerFaceColor', c.orange, 'MarkerEdgeColor', 'w', 'MarkerSize', 4, 'LineWidth', 0.93, 'DisplayName', 'Gear-2 (T/40...T/320)');
loglog(bx, S.newton_solves(1:6), S.max_abs_balance_J(1:6), 's', 'Color', c.blue, 'MarkerFaceColor', c.blue, 'MarkerEdgeColor', 'w', 'MarkerSize', 4, 'DisplayName', 'PH (fixed, Newton rule, SD)');
set(bx,'XScale','log','YScale','log'); ylim(bx,[1e-11 1e-2]); fix_solves_axis(bx);
xlabel(bx,'Newton solves'); ylabel(bx,'max $|$residual$|$ [J]'); maat_title(bx,'(b) Balance defect vs. cost');
legend(bx,'Location','east','Box','off','FontSize',5.5);
for l_ = findall(fig,'Type','legend').', l_.ItemTokenSize = [14 8]; end
for a_ = findall(fig,'Type','axes').', a_.XMinorGrid = 'off'; a_.YMinorGrid = 'off'; end
maat_save(fig, P, 'fig14_ring_energy_balance');
end

function fix_solves_axis(ax)
ax.XLim = [150 8000]; ax.XTick = [200 500 1000 2000 5000]; ax.XTickLabel = {'200','500','1000','2000','5000'}; ax.XMinorTick = 'off'; ax.XTickLabelRotation = 0;
end
