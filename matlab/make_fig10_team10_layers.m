function make_fig10_team10_layers()
%MAKE_FIG10_TEAM10_LAYERS  Figure 10: flux density at the probes computed with three, six and ten
%   layers through the thickness, measured, and LS-DYNA solution with eight elements (up to 15 ms).
%   (a) S1, (b) S2, (c) S3.
%   Data: data/team10/probes/*.csv, data/team10/reference_digitized/*.csv
P = maat_setup(); Dp = fullfile(P.data,'team10','probes'); Dr = fullfile(P.data,'team10','reference_digitized');
d = {maat_read(fullfile(Dp,'probes_3layers.csv')), maat_read(fullfile(Dp,'probes_6layers_0-25ms.csv')), maat_read(fullfile(Dp,'probes_10layers.csv'))};
sty = {'--', [0.420 0.682 0.839], 'o', '3 layers'; '-.', [0.129 0.443 0.710], 's', '6 layers'; '-', [0.031 0.188 0.420], '^', '10 layers'};
ymax = [0.8 0.4 0.45]; letters = 'abc';
fig = figure('Units','inches','Position',[1 1 6.3 2.55],'Color','w');
tiledlayout(1,3,'TileSpacing','compact','Padding','compact');
for i = 1:3
  nk = maat_read(fullfile(Dr,sprintf('nakata_B%d_exp_digitized.csv',i)), 1, [1 2]);
  ls8 = maat_read(fullfile(Dr,sprintf('lsdyna_team10_B%d_8elem_digitized.csv',i)), 1);
  nexttile; hold on; grid on
  m = nk(:,1)*1e3 <= 25;
  plot(nk(m,1)*1e3, nk(m,2), 'o', 'MarkerSize', 2.6, 'MarkerFaceColor', [.25 .25 .25], 'MarkerEdgeColor', 'none', 'DisplayName', 'Measurement');
  k8 = ls8(:,1) <= 15;
  plot(ls8(k8,1), ls8(k8,2), '-', 'Color', [0.878 0.510 0.078], 'LineWidth', 1.5, 'DisplayName', 'LS-DYNA, 8 elements');
  for n = 1:3
    mm = d{n}(:,1) <= 25;
    plot(d{n}(mm,1), d{n}(mm,i+1), 'LineStyle', sty{n,1}, 'Color', sty{n,2}, 'LineWidth', 1.3, 'Marker', sty{n,3}, ...
         'MarkerSize', 2.8, 'MarkerFaceColor', sty{n,2}, 'MarkerEdgeColor', 'w', 'DisplayName', sty{n,4});
  end
  xlim([0 25]); ylim([0 ymax(i)]); xlabel('$t$ (ms)'); maat_title(gca, sprintf('(%s) S%d', letters(i), i));
  if i == 1, ylabel('$|B|$ (T)'); legend('Location','northwest','Box','off','FontSize',6.3); end
end
maat_save(fig, P, 'fig10_team10_layers');
end
