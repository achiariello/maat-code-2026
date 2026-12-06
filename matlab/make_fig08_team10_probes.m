function make_fig08_team10_probes()
%MAKE_FIG08_TEAM10_PROBES  Figure 8: TEAM Problem 10, flux density at the probes.
%   (a) present solution (six layers) and measurements up to 107 ms,
%   (b) first 25 ms at S1 for 3, 6 and 10 layers, measurement, numerical solution of
%       Albanese-Hantila-Rubinacci (1996) and LS-DYNA solution with 8 elements.
%   Data: data/team10/probes/probes_*layers*.csv   (t_ms, |B| at S1, S2, S3 [T], ...)
%         data/team10/reference_digitized/*.csv     (digitized from the literature)
P = maat_setup(); Dp = fullfile(P.data,'team10','probes'); Dr = fullfile(P.data,'team10','reference_digitized');
full = maat_read(fullfile(Dp,'probes_6layers_0-107ms.csv'));
l6   = maat_read(fullfile(Dp,'probes_6layers_0-25ms.csv'));
l3   = maat_read(fullfile(Dp,'probes_3layers.csv'));
l10  = maat_read(fullfile(Dp,'probes_10layers.csv'));
nk = cell(1,3); ls8 = cell(1,3);
for i = 1:3
  nk{i}  = maat_read(fullfile(Dr,sprintf('nakata_B%d_exp_digitized.csv',i)), 1, [1 2]);
  ls8{i} = maat_read(fullfile(Dr,sprintf('lsdyna_team10_B%d_8elem_digitized.csv',i)), 1);
end
ahr = maat_read(fullfile(Dr,'ahr96_S1_numerical_markers_digitized.csv'), 1);
cols = [0.839 0.153 0.157; 0.122 0.467 0.706; 0.173 0.627 0.173];
fig = figure('Units','inches','Position',[1 1 6.3 2.9],'Color','w');
tiledlayout(1,2,'TileSpacing','compact','Padding','compact');
nexttile; hold on; grid on
for i = 1:3
  plot(nk{i}(:,1)*1e3, nk{i}(:,2), 'o', 'MarkerSize', 2.2, 'MarkerFaceColor', cols(i,:), 'MarkerEdgeColor', 'none', 'DisplayName', sprintf('Experiment B%d', i));
  plot(full(:,1), full(:,1+i), '-', 'Color', cols(i,:), 'LineWidth', 1.2, 'DisplayName', sprintf('PH-PEEC S%d', i));
end
xlim([0 107]); ylim([0 1.8]); xlabel('$t$ (ms)'); ylabel('$|B|$ (T)'); maat_title(gca,'(a) Probes S1--S3, 0--107 ms');
legend('Location','southeast','NumColumns',2,'Box','off','FontSize',5.5);
nexttile; hold on; grid on
plot(nk{1}(:,1)*1e3, nk{1}(:,2), 'ko', 'MarkerSize', 2.5, 'MarkerFaceColor', 'k', 'DisplayName', 'Experiment (Nakata) B1');
plot(ahr(:,1), ahr(:,2), '+', 'MarkerSize', 5, 'Color', [.4 .4 .4], 'LineWidth', 1.3, 'DisplayName', 'Albanese et al. 1996 (numerical)');
k = ls8{1}(:,1) <= 15;
plot(ls8{1}(k,1), ls8{1}(k,2), '-', 'Color', [0.878 0.510 0.078], 'LineWidth', 1.5, 'DisplayName', 'LS-DYNA, 8 elements');
plot(l3(:,1),  l3(:,2),  '--', 'Color', [0.420 0.682 0.839], 'LineWidth', 1.2, 'DisplayName', 'PH-PEEC, 3 layers');
plot(l6(:,1),  l6(:,2),  '-.', 'Color', [0.129 0.443 0.710], 'LineWidth', 1.3, 'DisplayName', 'PH-PEEC, 6 layers');
plot(l10(:,1), l10(:,2), '-',  'Color', [0.031 0.188 0.420], 'LineWidth', 1.3, 'DisplayName', 'PH-PEEC, 10 layers');
xlim([0 25]); ylim([0 0.8]); xlabel('$t$ (ms)'); ylabel('$|B|$ at S1 (T)'); maat_title(gca,'(b) S1, effect of layers through thickness');
legend('Location','northwest','Box','off','FontSize',6);
maat_save(fig, P, 'fig08_team10_probes');
end
