function make_fig03_kettunen_forsman()
%MAKE_FIG03_KETTUNEN_FORSMAN  Figure 3: validation on the problems of Kettunen and Forsman.
%   Total current and ohmic power of the magnetic ring (a,b) and of the FELIX brick (c,d).
%   Gray: curves digitized from the reference; colored: PEEC solutions on cubic meshes.
%   Data: data/kettunen/results/*.csv   (t_ms, I_A, P_W)
%         data/kettunen/reference_digitized/*.csv
P = maat_setup();
R = fullfile(P.data,'kettunen','results'); D = fullfile(P.data,'kettunen','reference_digitized');
ring  = {'kettunen_ring_rise_h10.csv','$h$ = 10 mm',[0.788 0.635 0.153]; ...
         'kettunen_ring_rise_h5.csv', '$h$ = 5 mm', [0.122 0.467 0.706]; ...
         'kettunen_ring_rise_h4.csv', '$h$ = 4 mm', [0.839 0.153 0.157]};
felix = {'kettunen_felix_h12.7.csv','$h$ = 12.7 mm',[0.122 0.467 0.706]; ...
         'kettunen_felix_h6.35.csv','$h$ = 6.35 mm',[0.839 0.153 0.157]};
panels = { ring,  2,'paper_ring_I_A.csv', '(a) Magnetic ring: total current $I$ (A)',1; ...
           ring,  3,'paper_ring_P_W.csv', '(b) Magnetic ring: ohmic power $P$ (W)',1; ...
           felix, 2,'paper_felix_I_kA.csv','(c) FELIX brick: total current $I$ (kA)',1e-3; ...
           felix, 3,'paper_felix_P_W.csv', '(d) FELIX brick: ohmic power $P$ (W)',1};
fig = figure('Units','inches','Position',[1 1 6.3 4.6],'Color','w');
tiledlayout(2,2,'TileSpacing','compact','Padding','compact');
for k = 1:4
  runs = panels{k,1}; col = panels{k,2}; sc = panels{k,5};
  nexttile; hold on; grid on; ax = gca; ax.GridAlpha = 0.25;
  p = maat_read(fullfile(D,panels{k,3}), 1);
  plot(p(:,1), p(:,2), 'Color', [0.13 0.13 0.13 0.5], 'LineWidth', 2.0, 'DisplayName', 'Kettunen \& Forsman (digitized)');
  for j = 1:size(runs,1)
    d = maat_read(fullfile(R, runs{j,1}));
    plot(d(:,1), d(:,col)*sc, 'Color', runs{j,3}, 'LineWidth', 1.1, 'DisplayName', ['PEEC ' runs{j,2}]);
  end
  maat_title(gca, panels{k,4}); xlabel('$t$ (ms)'); xlim([0 20]);
  if k <= 2, loc = 'northeast'; else, loc = 'southeast'; end
  legend('Location', loc, 'Box', 'off', 'FontSize', 6);
end
maat_save(fig, P, 'fig03_kettunen_forsman');
end
