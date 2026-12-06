function make_fig05_team10_geometry()
%MAKE_FIG05_TEAM10_GEOMETRY  Figure 5: geometry of TEAM Problem 10.
%   (a) section in the x-z plane (plate, two channels, coil, probe surfaces S1-S3),
%   (b) top view with the footprints of the steel and of the coil.
%   All dimensions (mm) are given in this script; no data file is needed.
P = maat_setup(); H = team10_helpers();
RED = [0.753 0.224 0.169]; cPlate = H.color(1); cR = H.color(2); cL = H.color(4);
fig = figure('Units','inches','Position',[1 1 7.4 6.0],'Color','w');
tl = tiledlayout(2,1,'TileSpacing','loose','Padding','compact'); tl.TileSpacing = 'loose';
% ------------------------------------------------------------------ (a)
ax = nexttile; hold(ax,'on'); axis(ax,'equal'); xlim(ax,[-135 175]); ylim(ax,[-88 88]);
redraw_a(ax,H,RED,cPlate,cR,cL);
xlabel(ax,'$x$ (mm)'); ylabel(ax,'$z$ (mm)'); maat_title(ax,'(a) Section in the $x$--$z$ plane (depth 50 mm in $y$)');
% ------------------------------------------------------------------ (b)
bx = nexttile; hold(bx,'on'); axis(bx,'equal'); xlim(bx,[-135 175]); ylim(bx,[-118 112]);
po = H.roundsq(0,0,100,50); pi_ = H.roundsq(0,0,75,25);
ring = subtract(polyshape(po), polyshape(pi_));
plot(bx, ring, 'FaceColor',[0.953 0.851 0.831],'EdgeColor','none','FaceAlpha',1);
plot(bx,[po(:,1);po(1,1)],[po(:,2);po(1,2)],'-','Color',RED,'LineWidth',1.0);
plot(bx,[pi_(:,1);pi_(1,1)],[pi_(:,2);pi_(1,2)],'-','Color',RED,'LineWidth',1.0);
fa = @(pos,c,a) patch(bx,'XData',[pos(1) pos(1)+pos(3) pos(1)+pos(3) pos(1)],'YData',[pos(2) pos(2) pos(2)+pos(4) pos(2)+pos(4)],'FaceColor',c,'FaceAlpha',a,'EdgeColor','k','LineWidth',0.6);
fa([2.1 -25 120 50],cR,0.55); fa([-122.1 -25 120 50],cL,0.55);
fa([-1.6 -25 3.2 50],cPlate,1); fa([122.1 -25 3.2 50],cR,1); fa([-125.3 -25 3.2 50],cL,1);
rectangle(bx,'Position',[0 0 125.3 25],'EdgeColor','k','LineStyle','--','LineWidth',0.7);
text(bx,108,-62,{'coil: rounded square,','sides 150/200 mm,','corner radii 25/50 mm,','axial height 100 mm'},'Color',RED,'FontSize',7,'VerticalAlignment','middle');
text(bx,62,-35,'steel channel, 50 mm wide','FontSize',7,'HorizontalAlignment','center');
text(bx,-22,42,'plate','FontSize',7); H.arrow(bx,[-12 38],[-0.5 20],'k');
text(bx,62,31,'S1--S3: surfaces on $0 \le y \le 25$ mm','FontSize',6.5,'HorizontalAlignment','center');
H.arrow(bx,[-100 -108],[100 -108],'k',true); text(bx,0,-103,'200 mm','FontSize',6.5,'HorizontalAlignment','center');
xlabel(bx,'$x$ (mm)'); ylabel(bx,'$y$ (mm)'); maat_title(bx,'(b) Top view: footprints of the steel and of the coil');
maat_save(fig, P, 'fig05_team10_geometry');
end

function redraw_a(ax,H,RED,cPlate,cR,cL)
hold(ax,'on');
rectangle(ax,'Position',[-1.6 -63.2 3.2 126.4],'FaceColor',cPlate,'EdgeColor','k','LineWidth',0.6);
for sx = [1 -1]
  if sx > 0, c = cR; x0 = 2.1; xl_ = 122.1; xc = 75; else, c = cL; x0 = -122.1; xl_ = -125.3; xc = -100; end
  for z0 = [60 -63.2], rectangle(ax,'Position',[x0 z0 120 3.2],'FaceColor',c,'EdgeColor','k','LineWidth',0.6); end
  rectangle(ax,'Position',[xl_ -63.2 3.2 126.4],'FaceColor',c,'EdgeColor','k','LineWidth',0.6);
  rectangle(ax,'Position',[xc -50 25 100],'FaceColor',[0.878 0.690 0.659],'EdgeColor',RED,'LineWidth',0.8);
  hatch_rect(ax, xc, -50, 25, 100, 8, RED);
  text(ax, sx*87.5, 0, {'coil','162 turns'}, 'HorizontalAlignment','center','Color',RED,'FontSize',7,'BackgroundColor',[1 1 1],'Margin',1);
end
text(ax,-30,22,'plate','FontSize',7.5,'HorizontalAlignment','center'); H.arrow(ax,[-20 22],[-2.5 20],'k');
text(ax,70,75,'upper cross-piece (flange of the channel)','FontSize',7.5,'HorizontalAlignment','center'); H.arrow(ax,[70 71],[70 64.5],'k');
text(ax,139,35,'leg','FontSize',7.5,'HorizontalAlignment','left'); H.arrow(ax,[137 35],[127 35],'k');
text(ax,16,40,'0.5 mm air gap','FontSize',7,'Color',RED,'HorizontalAlignment','left'); H.arrow(ax,[18 43],[2.4 61],RED);
plot(ax,[0 1.6],[0 0],'-','Color',RED,'LineWidth',2.6); text(ax,5,3,'S1','Color',RED,'FontSize',8,'FontWeight','bold');
plot(ax,[41.8 41.8],[60 63.2],'-','Color',RED,'LineWidth',2.6); text(ax,44,57,'S2','Color',RED,'FontSize',8,'FontWeight','bold');
plot(ax,[122.1 125.3],[0 0],'-','Color',RED,'LineWidth',2.6); text(ax,112,4,'S3','Color',RED,'FontSize',8,'FontWeight','bold');
H.arrow(ax,[-125.3 -72],[125.3 -72],'k',true); text(ax,0,-80,'250.6 mm','FontSize',6.5,'HorizontalAlignment','center');
H.arrow(ax,[133 -60],[133 60],'k',true); text(ax,136,-8,{'120 mm','(window)'},'FontSize',6.5,'VerticalAlignment','middle');
end

function hatch_rect(ax, x0, y0, w, h, spacing, col)
% 45-degree hatching of the rectangle [x0,x0+w] x [y0,y0+h]
for c = -h:spacing:w
  xa = max(x0, x0 + c); ya = y0 + (xa - (x0 + c));
  xb = min(x0 + w, x0 + c + h); yb = y0 + (xb - (x0 + c));
  if xb > xa, plot(ax, [xa xb], [ya yb], '-', 'Color', col, 'LineWidth', 0.5); end
end
end
