function make_fig15_ring_dissipation()
%MAKE_FIG15_RING_DISSIPATION  Figure 15: dissipated energy of the saturating ring.
%   (a) cumulative dissipated energy D(t) of the reference and of the PH and Gear-2 solutions (T/40),
%   (b) relative error of D of selected runs.
%   Data: data/ring_periodic/ring_per_ref.csv, ring_per_run*.csv
P = maat_setup(); R = ring_periodic_data(); c = R.col; T = R.T;
fig = figure('Units','inches','Position',[1 1 5.35 2.45],'Color','w');
tiledlayout(1,5,'TileSpacing','compact','Padding','compact');
ax = nexttile([1 2]); hold(ax,'on'); grid(ax,'on'); ax.GridColor = [.9 .9 .9]; ax.GridAlpha = 1;
plot(ax, R.ref(:,1)/T, R.ref(:,3), '-', 'Color', c.ink, 'LineWidth', 1.36, 'DisplayName', 'reference (ode15s)');
plot(ax, R.run{1}(:,1)/T, R.run{1}(:,4), '--', 'Color', c.blue, 'LineWidth', 0.87, 'DisplayName', 'PH fixed T/40');
plot(ax, R.run{7}(:,1)/T, R.run{7}(:,4), ':', 'Color', c.orange, 'LineWidth', 1.2, 'DisplayName', 'Gear-2 T/40');
xlim(ax,[0 10]); xlabel(ax,'$t/T$ (periods)'); ylabel(ax,'cumulative dissipated energy $D(t)$ [J]');
maat_title(ax,'(a) Dissipated energy $D(t)$'); legend(ax,'Location','northwest','Box','off','FontSize',5.5);
bx = nexttile([1 3]); hold(bx,'on'); grid(bx,'on'); bx.GridColor = [.9 .9 .9]; bx.GridAlpha = 1; bx.YScale = 'log';
sel = {7,'-',c.G2{1},'Gear-2 T/40'; 10,'-',c.G2{4},'Gear-2 T/320'; 1,'-',c.PH{1},'PH fixed T/40'; 2,'-',c.PH{2},'PH fixed T/80'; 5,'--',c.PH{5},'PH SD 1e-3'};
for q = 1:size(sel,1)
  r = R.run{sel{q,1}}; semilogy(bx, r(:,1)/T, max(r(:,9),1e-9), 'LineStyle', sel{q,2}, 'Color', sel{q,3}, 'LineWidth', 0.93, 'DisplayName', sel{q,4});
end
xlim(bx,[0 10]); ylim(bx,[1e-6 1e-1]); xlabel(bx,'$t/T$ (periods)'); ylabel(bx,'$|D-D_{ref}|/D_{ref}$');
maat_title(bx,'(b) Relative error of the dissipated energy'); legend(bx,'Location','southeast','NumColumns',2,'Box','off','FontSize',5.5);
for l_ = findall(fig,'Type','legend').', l_.ItemTokenSize = [14 8]; end
for a_ = findall(fig,'Type','axes').', a_.XMinorGrid = 'off'; a_.YMinorGrid = 'off'; end
maat_save(fig, P, 'fig15_ring_dissipation');
end
