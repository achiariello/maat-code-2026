function make_fig02_excitations()
%MAKE_FIG02_EXCITATIONS  Figure 2: excitations of the simulated problems.
%   (a) applied B_z(t) of the ring and of the FELIX brick, (b) dB_z/dt,
%   (c) coil current of TEAM Problem 10 and ampere-turns.
%   Data: data/forcing/ring_felix_Bz.csv, data/forcing/team10_coil_current.csv
P = maat_setup();
F = maat_read(fullfile(P.data,'forcing','ring_felix_Bz.csv'), 1);   % t, Bring, dBring, Bfel, dBfel
C = maat_read(fullfile(P.data,'forcing','team10_coil_current.csv'), 1);   % t, I, NI
grn = [0.106 0.620 0.467]; org = [0.851 0.373 0.008]; g = [0.15 0.15 0.15];
fig = figure('Units','inches','Position',[1 1 7.4 2.5],'Color','w');
tiledlayout(1,3,'TileSpacing','loose','Padding','compact');
nexttile; hold on
plot(F(:,1), F(:,2), 'Color', grn, 'LineWidth', 1.2);
plot(F(:,1), F(:,4), '--', 'Color', org, 'LineWidth', 1.2);
yline(100, ':', 'Color', [.7 .7 .7]);
xlim([0 50]); ylim([0 110]); xlabel('$t$ (ms)'); ylabel('$B_z$ (mT)'); maat_title(gca,'(a)');
legend({'ring, $\tau=10$ ms','FELIX, $\tau=11.9$ ms'}, 'Location','southeast','Box','off','FontSize',6);
nexttile; hold on
plot(F(:,1), F(:,3), 'Color', grn, 'LineWidth', 1.2);
plot(F(:,1), F(:,5), '--', 'Color', org, 'LineWidth', 1.2);
xlim([0 50]); ylim([0 11.5]); xlabel('$t$ (ms)'); ylabel('$\mathrm{d}B_z/\mathrm{d}t$ (T/s)'); maat_title(gca,'(b)');
legend({'ring','FELIX'}, 'Location','northeast','Box','off','FontSize',6);
ax = nexttile; hold on
yyaxis left; plot(C(:,1), C(:,2), 'Color', g, 'LineWidth', 1.2); ylim([0 6.2]); ylabel('$I$ (A)'); ax.YAxis(1).Color = 'k';
Iinf = 5.64; yline(Iinf, ':', 'Color', [.7 .7 .7]);
text(300, Iinf+0.25, '$I_\infty=5.64$ A', 'FontSize', 6, 'HorizontalAlignment','right', 'Color', [.35 .35 .35]);
i100 = find(C(:,1) >= 100, 1); plot(C(i100,1), C(i100,2), 'o', 'MarkerSize', 3, 'MarkerFaceColor', org, 'MarkerEdgeColor', org);
text(110, 2.0, '790 A-turns (static study)', 'FontSize', 6);
yyaxis right; ylim([0 6.2*162]); ylabel('ampere-turns $NI$ (A)'); ax.YAxis(2).Color = 'k';
xlim([0 300]); xlabel('$t$ (ms)'); maat_title(ax,'(c)');
maat_save(fig, P, 'fig02_excitations');
end
