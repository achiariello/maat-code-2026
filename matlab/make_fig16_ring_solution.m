function make_fig16_ring_solution()
%MAKE_FIG16_RING_SOLUTION  Figure 16: solution of the saturating ring.
%   (a) total current in periods 9 and 10, (b) error of the current normalized with the peak of
%   the reference, (c) Joule power in period 10, (d) relative error of the current peak in each period.
%   Data: data/ring_periodic/ring_per_ref.csv, ring_per_run*.csv
P = maat_setup(); R = ring_periodic_data(); c = R.col; T = R.T; ref = R.ref; tr = ref(:,1); Ir = ref(:,2);
fig = figure('Units','inches','Position',[1 1 5.35 4.7],'Color','w');
tiledlayout(2,2,'TileSpacing','compact','Padding','compact');
% (a)
ax = nexttile; hold(ax,'on'); grid(ax,'on'); ax.GridColor = [.9 .9 .9]; ax.GridAlpha = 1;
m = tr >= 8*T & tr <= 10*T; plot(ax, tr(m)/T, Ir(m), '-', 'Color', c.ink, 'LineWidth', 1.36, 'DisplayName', 'reference');
r = R.run{1}; m = r(:,1) >= 8*T-1e-9; plot(ax, r(m,1)/T, r(m,2), '--', 'Color', c.blue, 'LineWidth', 0.87, 'DisplayName', R.names{1});
r = R.run{7}; m = r(:,1) >= 8*T-1e-9; plot(ax, r(m,1)/T, r(m,2), ':', 'Color', c.orange, 'LineWidth', 1.2, 'DisplayName', R.names{7});
ylim(ax,[-58 42]); xlabel(ax,'$t/T$'); ylabel(ax,'source-loop current $I$ [A]'); maat_title(ax,'(a) Current, periods 9--10');
legend(ax,'Location','south','NumColumns',3,'Box','off','FontSize',5);
% (b)
bx = nexttile; hold(bx,'on'); grid(bx,'on'); bx.GridColor = [.9 .9 .9]; bx.GridAlpha = 1; bx.YScale = 'log';
for k = [1 3 5 7 10]
  r = R.run{k}; if k < 7, cc = c.PH{k}; else, cc = c.G2{k-6}; end
  semilogy(bx, r(:,1)/T, max(r(:,8),1e-8), 'Color', cc, 'LineWidth', 0.81, 'DisplayName', R.names{k});
end
xlim(bx,[0 10]); ylim(bx,[1e-9 1]); xlabel(bx,'$t/T$'); ylabel(bx,'$|I-I_{ref}|/I_{pk}$'); maat_title(bx,'(b) Pointwise current error');
legend(bx,'Location','south','NumColumns',2,'Box','off','FontSize',5);
% (c)
cx = nexttile; hold(cx,'on'); grid(cx,'on'); cx.GridColor = [.9 .9 .9]; cx.GridAlpha = 1;
sty = {10,'-',c.G2{4}; 2,'--',c.PH{2}; 1,'-',c.blue; 7,'-',c.G2{1}};
for q = 1:4
  r = R.run{sty{q,1}}; m = r(:,1) >= 9*T-1e-9;
  plot(cx, r(m,1)/T, r(m,3), 'LineStyle', sty{q,2}, 'Color', sty{q,3}, 'LineWidth', 0.93, 'DisplayName', R.names{sty{q,1}});
end
ylim(cx,[-0.3 13]); xlabel(cx,'$t/T$'); ylabel(cx,'Joule power $x^{\prime}Rx$ [W]'); maat_title(cx,'(c) Joule power, period 10');
legend(cx,'Location','northeast','NumColumns',2,'Box','off','FontSize',5.3);
% (d)
dx = nexttile; hold(dx,'on'); grid(dx,'on'); dx.GridColor = [.9 .9 .9]; dx.GridAlpha = 1; dx.YScale = 'log';
fine = linspace(0, 10*T, 40001).'; pr = peaks_(tr, Ir, fine, T); xs = 1:10;
sty = {1,'-',c.blue; 5,'--',c.aqua; 7,'-',c.G2{1}; 10,'-',c.G2{4}};
for q = 1:4
  k = sty{q,1}; pk = peaks_(R.run{k}(:,1), R.run{k}(:,2), fine, T);
  semilogy(dx, xs, max(abs(pk-pr)./pr, 1e-8), 'LineStyle', sty{q,2}, 'Color', sty{q,3}, 'LineWidth', 0.87, 'Marker', 'o', 'MarkerSize', 4, ...
           'MarkerFaceColor', sty{q,3}, 'MarkerEdgeColor', 'w', 'DisplayName', R.names{k});
end
ylim(dx,[1e-7 3]); xlabel(dx,'period'); ylabel(dx,'$|$peak $-$ peak$_{ref}|/$peak$_{ref}$'); maat_title(dx,'(d) Per-period error of the current peak');
legend(dx,'Location','northeast','NumColumns',2,'Box','off','FontSize',5.3);
for l_ = findall(fig,'Type','legend').', l_.ItemTokenSize = [14 8]; end
for a_ = findall(fig,'Type','axes').', a_.XMinorGrid = 'off'; a_.YMinorGrid = 'off'; end
maat_save(fig, P, 'fig16_ring_solution');
end

function pk = peaks_(t, I, fine, T)
f = interp1(t, I, fine, 'pchip'); pk = zeros(10,1);
for p = 0:9
  m = fine >= p*T & fine < (p+1)*T; pk(p+1) = max(abs(f(m)));
end
end
