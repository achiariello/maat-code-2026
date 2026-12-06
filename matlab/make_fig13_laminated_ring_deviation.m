function make_fig13_laminated_ring_deviation()
%MAKE_FIG13_LAMINATED_RING_DEVIATION  Figure 13: deviation of the mixed meshes from the reference,
%   as a percentage of the peak of the reference, at 50 Hz, 500 Hz and 2 kHz.
%   Data: see make_fig12_laminated_ring_flux
P = maat_setup();
[ref, curves, S, col] = laminated_ring_data();
freqs = [50 500 2000]; names = {'50 Hz','500 Hz','2 kHz'};
fig = figure('Units','inches','Position',[1 1 7.4 3.1],'Color','w');
tiledlayout(1,3,'TileSpacing','compact','Padding','compact');
for q = 1:3
  ax = nexttile; hold(ax,'on'); grid(ax,'on'); ax.GridAlpha = 0.2;
  r = ref(ref(:,1)==freqs(q) & ref(:,2)==2, :); pk = max(abs(r(:,4)));
  yline(0, 'k-', 'LineWidth', 0.6);
  for k = 1:numel(curves)
    c = curves{k}; c = c(c(:,1)==freqs(q), :);
    dev = (c(:,3) - interp1(r(:,3), r(:,4), c(:,2))) / pk * 100;
    hh(k) = plot(c(:,2), dev, '-', 'Color', col(k,:), 'LineWidth', 1.1); %#ok<AGROW>
  end
  xlim([0 1]); xlabel('$t/T$'); maat_title(ax, names{q}); ax.Title.FontSize = 9;
  if q == 1, ylabel('deviation (\% of ref. peak)'); end
end
lab = arrayfun(@(k) sprintf('$h$ = %g mm', S.h_mm(k)), 1:numel(curves), 'UniformOutput', false);
lg = legend(ax, hh, lab, 'NumColumns', 4, 'Box', 'off', 'FontSize', 7); lg.Layout.Tile = 'south';
maat_save(fig, P, 'fig13_laminated_ring_deviation');
end
