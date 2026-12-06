function make_fig11_laminated_ring_mesh()
%MAKE_FIG11_LAMINATED_RING_MESH  Figure 11: mixed mesh of the laminated ring with step h = 3 mm.
%   (a) section of the ring: bricks inside the material and prisms that replace the boundary
%       bricks (cut by the chord polygons of 64 sides); (b) detail of the wall.
%   Data: data/laminated_ring/meshes/mixed_h3_na64.csv   (cell, is_brick, vertex, x_mm, y_mm)
P = maat_setup();
T = maat_read(fullfile(P.data,'laminated_ring','meshes','mixed_h3_na64.csv'), 1);
cellId = T(:,1); isb = T(:,2); xy = T(:,4:5); ids = unique(cellId).';
cB = [0.816 0.886 0.945]; eB = [0.231 0.451 0.686]; cP = [0.961 0.784 0.627]; eP = [0.753 0.396 0.118];
na = 64; r1 = 40; r2 = 50; tj = 2*pi*(0:na-1)/na; Qo = r2*[cos(tj); sin(tj)].'; Qi = r1*[cos(tj); sin(tj)].';
nb = 0; np = 0;
fig = figure('Units','inches','Position',[1 1 7.4 4.2],'Color','w');
tiledlayout(1,2,'TileSpacing','compact','Padding','compact');
for pnl = 1:2
  ax = nexttile; hold(ax,'on'); axis(ax,'equal');
  for c = ids
    r = cellId == c; X = xy(r,1); Y = xy(r,2);
    if isb(find(r,1)) == 1
      patch(ax, X, Y, cB, 'EdgeColor', eB, 'LineWidth', 0.5); if pnl==1, nb = nb + 1; end
    else
      patch(ax, X, Y, cP, 'EdgeColor', eP, 'LineWidth', 0.5); if pnl==1, np = np + 1; end
    end
  end
  plot(ax,[Qo(:,1);Qo(1,1)],[Qo(:,2);Qo(1,2)],'k-','LineWidth',1.0);
  plot(ax,[Qi(:,1);Qi(1,1)],[Qi(:,2);Qi(1,2)],'k-','LineWidth',1.0);
  if pnl == 1
    xlim(ax,[-52 52]); ylim(ax,[-52 52]); axis(ax,'off'); maat_title(ax,'(a) mixed mesh, $h = 3$ mm');
    ax.Title.Visible = 'on'; ax.TitleHorizontalAlignment = 'left';
  else
    xlim(ax,[38.3 51.2]); ylim(ax,[-8.2 8.2]); axis(ax,'off'); maat_title(ax,'(b) radial detail of the wall');
    ax.Title.Visible = 'on'; ax.TitleHorizontalAlignment = 'left';
  end
end
h1 = patch(ax,'XData',nan,'YData',nan,'FaceColor',cB,'EdgeColor',eB);
h2 = patch(ax,'XData',nan,'YData',nan,'FaceColor',cP,'EdgeColor',eP);
lg = legend(ax,[h1 h2],{sprintf('bricks (%d)',nb), sprintf('cut prisms (%d)',np)},'Orientation','horizontal','Box','off');
lg.Layout.Tile = 'south';
maat_save(fig, P, 'fig11_laminated_ring_mesh');
end
