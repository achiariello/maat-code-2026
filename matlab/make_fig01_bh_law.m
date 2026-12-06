function make_fig01_bh_law()
%MAKE_FIG01_BH_LAW  Figure 1: B-H law of the TEAM Problem 10 steel and the inverse law H(M).
%   (a) full law, (b) low-field region, (c) H(M) used by the solver.
%   Data: data/material/team10_bh_table.csv, team10_bh_quadratic.csv
P = maat_setup(); mu0 = 4e-7*pi;
T = maat_read(fullfile(P.data,'material','team10_bh_table.csv'), 1);   Ht = T(:,1); Bt = T(:,2);
q = maat_read(fullfile(P.data,'material','team10_bh_quadratic.csv'), 1); a = q(1); b = q(2); c = q(3); Ms = q(4);
Hs = -b/(2*a); Mq = @(H) (a*H.^2 + b*H + c)/mu0;
Mmax = Mq(Hs); Mcut = 0.99*Mmax;
r = roots([a, b, c - mu0*Mcut]); r = r(imag(r)==0); Hcut = r(r > Ht(end) & r < Hs);
% regularized inverse law H(M): table (M = B/mu0 - H) + quadratic branch, joined by PCHIP
Mtab = Bt(1:end-1)/mu0 - Ht(1:end-1); Hq = linspace(Ht(end), Hcut, 200); Mqn = Mq(Hq);
Mn = [Mtab; Mqn(:)]; Hn = [Ht(1:end-1); Hq(:)]; assert(all(diff(Mn) > 0));
pp = pchip(Mn, Hn); dpp = mkpp(pp.breaks, [3*pp.coefs(:,1), 2*pp.coefs(:,2), pp.coefs(:,3)]);
slope = ppval(dpp, Mcut);
Hreg = @(M) ppval(pp, min(M, Mcut)) .* (M <= Mcut) + (ppval(pp, Mcut) + slope*(M - Mcut)) .* (M > Mcut);
Bpub = @(H) Bpub_(H, Ht, Bt, mu0, a, b, c, Hs, Ms);
g = [0.17 0.17 0.17]; org = [0.85 0.37 0.01]; grn = [0.11 0.62 0.47];

fig = figure('Units','inches','Position',[1 1 7.4 2.75],'Color','w');
tl = tiledlayout(1,3,'TileSpacing','loose','Padding','compact');
% (a)
nexttile; hold on
Hp = linspace(0,60000,3000); Mg = linspace(0,Mcut,4000); Hr = Hreg(Mg);
Me = linspace(Mcut, Mcut*1.0123, 200); He = Hreg(Me);
h1 = plot(Hp/1e3, Bpub(Hp), 'Color', g, 'LineWidth', 1.2);
h2 = plot(Hr/1e3, mu0*(Hr+Mg), '--', 'Color', org, 'LineWidth', 1.0);
plot(He/1e3, mu0*(He+Me), ':', 'Color', org, 'LineWidth', 1.0);
h3 = plot(Ht/1e3, Bt, 'o', 'MarkerSize', 3, 'MarkerFaceColor', grn, 'MarkerEdgeColor', grn);
xline(Hs/1e3, ':', 'Color', [.6 .6 .6]); text(Hs/1e3+0.8, 0.08, '$H^*$', 'Color', [.35 .35 .35]);
xlim([0 60]); ylim([0 2.4]); xlabel('$H$ (kA/m)'); ylabel('$B$ (T)'); maat_title(gca,'(a)');
legend([h1 h2 h3], {'measured law','regularized','table points'}, 'Location','east','Box','off','FontSize',6);
% (b)
nexttile; hold on
Hl = linspace(0,1000,2000); plot(Hl, Bpub(Hl), 'Color', g, 'LineWidth', 1.2);
Ml = linspace(0, Bt(21)/mu0 - 933, 3000); Hl2 = Hreg(Ml); plot(Hl2, mu0*(Hl2+Ml), '--', 'Color', org, 'LineWidth', 1.0);
m = Ht <= 1000; plot(Ht(m), Bt(m), 'o', 'MarkerSize', 3, 'MarkerFaceColor', grn, 'MarkerEdgeColor', grn);
xlim([0 1000]); ylim([0 1.6]); xlabel('$H$ (A/m)'); ylabel('$B$ (T)'); maat_title(gca,'(b) low-field region');
% (c)
nexttile; hold on
Hq2 = linspace(0, Hs, 6000); Mpub = Bpub(Hq2)/mu0 - Hq2;
h1 = plot(Mpub/1e6, Hq2/1e3, 'Color', g, 'LineWidth', 1.2);
h2 = plot(Mg/1e6, Hreg(Mg)/1e3, '--', 'Color', org, 'LineWidth', 1.0);
h3 = plot(Me/1e6, He/1e3, ':', 'Color', org, 'LineWidth', 1.0);
plot(Mtab/1e6, Ht(1:end-1)/1e3, 'o', 'MarkerSize', 2.5, 'MarkerFaceColor', grn, 'MarkerEdgeColor', grn);
xline(Mmax/1e6, ':', 'Color', [.6 .6 .6]); text(Mmax/1e6+.004, 3, '$M_{max}$', 'Rotation', 90, 'Color', [.35 .35 .35], 'FontSize', 7);
xline(Mcut/1e6, ':', 'Color', org); text(Mcut/1e6-.004, 22, '$0.99\,M_{max}$', 'Rotation', 90, 'Color', org, 'FontSize', 6, 'HorizontalAlignment','right');
xlim([1.2 1.74]); ylim([0 52]); xlabel('$M$ (MA/m)'); ylabel('$H$ (kA/m)');
maat_title(gca,'(c) $H(M)$ used by the solver');
legend([h1 h2 h3], {'measured law','PCHIP up to $0.99\,M_{max}$','linear extension'}, 'Location','northwest','Box','off','FontSize',6);
maat_save(fig, P, 'fig01_bh_law');
end

function B = Bpub_(H, Ht, Bt, mu0, a, b, c, Hs, Ms)
B = interp1(Ht, Bt, H, 'linear', 'extrap');
i = H > Ht(end); B(i) = mu0*H(i) + a*H(i).^2 + b*H(i) + c;
i = H > Hs;      B(i) = mu0*H(i) + Ms;
end
