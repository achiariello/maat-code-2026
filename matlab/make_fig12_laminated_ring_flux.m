function make_fig12_laminated_ring_flux()
%MAKE_FIG12_LAMINATED_RING_FLUX  Figure 12: flux linkage of the laminated ring, normalized by the
%   static flux linkage, versus t/T at 50 Hz, 500 Hz and 2 kHz: reference (grey) and mixed
%   brick/prism meshes of step h = 3, 2, 1.5 and 1 mm.
%   Data: data/laminated_ring/gd2004_ref_lin_n0_n2.csv     (reference, order n = 2)
%         data/laminated_ring/curves_mixed_h*.csv          (f_Hz, t/T, lambda/Ifl_static)
%         data/laminated_ring/summary_mixed_meshes.csv
P = maat_setup();
[ref, curves, S, col] = laminated_ring_data();
freqs = [50 500 2000]; names = {'50 Hz','500 Hz','2 kHz'};
fig = figure('Units','inches','Position',[1 1 7.4 3.3],'Color','w');
tl = tiledlayout(1,3,'TileSpacing','compact','Padding','compact');
for q = 1:3
  ax = nexttile; hold(ax,'on'); grid(ax,'on'); ax.GridAlpha = 0.2;
  r = ref(ref(:,1)==freqs(q) & ref(:,2)==2, :);
  hr = plot(r(:,3), r(:,4), '-', 'Color', [0.55 0.55 0.55], 'LineWidth', 3);
  for k = 1:numel(curves)
    c = curves{k}; c = c(c(:,1)==freqs(q), :);
    hh(k) = plot(c(:,2), c(:,3), '-', 'Color', col(k,:), 'LineWidth', 1.1); %#ok<AGROW>
  end
  xlim([0 1]); xlabel('$t/T$'); maat_title(ax, names{q}); ax.Title.FontSize = 9;
  if q == 1, ylabel('$\lambda$ / static flux'); end
end
lab = [{'Reference'}, arrayfun(@(k) sprintf('Mixed, $h$ = %g mm (%d cells)', S.h_mm(k), S.cells(k)), 1:numel(curves), 'UniformOutput', false)];
lg = legend(ax, [hr hh], lab, 'NumColumns', 3, 'Box', 'off', 'FontSize', 7); lg.Layout.Tile = 'south';
maat_save(fig, P, 'fig12_laminated_ring_flux');
end
