function make_fig04_ph_vs_exact()
%MAKE_FIG04_PH_VS_EXACT  Figure 4: port-Hamiltonian solver versus the exact solution
%   of the discrete linear problem (ring, h = 10 mm, maximum step 20 us).
%   (a) total current, (b) relative error.
%   Data: data/ring_ph_vs_exact/ring_ph_h10_dtmax2e-05_compare.csv
%         columns: t_ms, I_PH_A, P_PH_W, I_exact_A, P_exact_W
P = maat_setup();
d = maat_read(fullfile(P.data,'ring_ph_vs_exact','ring_ph_h10_dtmax2e-05_compare.csv'));
t = d(:,1); I = d(:,2); Ie = d(:,4);
fig = figure('Units','inches','Position',[1 1 6.3 2.5],'Color','w');
tiledlayout(1,2,'TileSpacing','compact','Padding','compact');
nexttile; hold on; grid on
plot(t, Ie, 'Color', [0.13 0.13 0.13 0.5], 'LineWidth', 2.0);
plot(t, I, 'Color', [0.122 0.467 0.706], 'LineWidth', 0.9);
xlabel('$t$ (ms)'); ylabel('$I$ (A)'); maat_title(gca,'(a) Ring, $h$ = 10 mm');
legend({'Exact (spectral)','PH, $\Delta t \le 20\ \mu$s'}, 'Box','off','FontSize',6.5);
nexttile; m = t > 0.3;
semilogy(t(m), abs(I(m)-Ie(m))./Ie(m), 'Color', [0.122 0.467 0.706], 'LineWidth', 1); grid on
xlabel('$t$ (ms)'); ylabel('$|I_{PH}-I_{ex}|/I_{ex}$'); maat_title(gca,'(b) Relative error');
maat_save(fig, P, 'fig04_ph_vs_exact');
end
