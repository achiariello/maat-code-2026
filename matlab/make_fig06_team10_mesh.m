function make_fig06_team10_mesh()
%MAKE_FIG06_TEAM10_MESH  Figure 6: mesh used in the transient simulations of TEAM Problem 10.
%   (a) voxel mesh (2400 cells, six layers through the 3.2 mm thickness), the three electrically
%       separate conductors in different colours (the coil is filamentary and is not meshed),
%   (b) section in the x-z plane (first layer of cells in y).
%   Data: data/team10/meshes/mesh_C_2400cells_6layers.csv   [block cx cy cz dx dy dz] (mm)
P = maat_setup(); H = team10_helpers();
A = maat_read(fullfile(P.data,'team10','meshes','mesh_C_2400cells_6layers.csv'));
fig = figure('Units','inches','Position',[1 1 7.4 5.6],'Color','w');
tl = tiledlayout(2,1,'TileSpacing','compact','Padding','compact'); tl.TileSpacing = 'compact';
% ---------------------------------------------------------------- (a) 3-D, exterior faces only
ax = nexttile; hold(ax,'on');
[V, F, blk] = exterior_faces(A);
col = zeros(numel(blk),3); for k = 1:numel(blk), col(k,:) = H.color(blk(k)); end
patch(ax,'Faces',F,'Vertices',V,'FaceVertexCData',col,'FaceColor','flat','EdgeColor','k','LineWidth',0.12);
xlim(ax,[-130 130]); ylim(ax,[-60 60]); zlim(ax,[-70 70]); pbaspect(ax,[260 120 140]); view(ax,-37.5,26); grid(ax,'on');
xlabel(ax,'$x$ (mm)'); ylabel(ax,'$y$ (mm)'); zlabel(ax,'$z$ (mm)');
maat_title(ax,'(a) Voxel mesh (2400 cells): the three electrically separate conductors');
h1 = patch(ax,'XData',nan,'YData',nan,'FaceColor',H.color(1),'EdgeColor','k');
h2 = patch(ax,'XData',nan,'YData',nan,'FaceColor',H.color(2),'EdgeColor','k');
h3 = patch(ax,'XData',nan,'YData',nan,'FaceColor',H.color(4),'EdgeColor','k');
legend(ax,[h1 h2 h3],{'plate (group 3)','right channel (group 1)','left channel (group 2)'},'Location','northwest','Box','off','FontSize',6.5);
% ---------------------------------------------------------------- (b) section
bx = nexttile; hold(bx,'on'); axis(bx,'equal');
H.section(bx, A, [-130 130], [-68 68], 0.25);
rectangle(bx,'Position',[-2.2 56 12.2 8.5],'EdgeColor',[0.753 0.224 0.169],'LineWidth',0.8);
text(bx,14,56.5,'detail shown in the air-gap figure','Color',[0.753 0.224 0.169],'FontSize',7);
xlabel(bx,'$x$ (mm)'); ylabel(bx,'$z$ (mm)'); maat_title(bx,'(b) Section in the $x$--$z$ plane (first layer of cells in $y$)');
maat_save(fig, P, 'fig06_team10_mesh');
end

function [V, F, blk] = exterior_faces(A)
% faces of the voxel mesh that belong to exactly one cell
n = size(A,1); V = zeros(24*n,3); K = zeros(6*n,6); B = zeros(6*n,1); r = 0;
for q = 1:n
  c = A(q,2:4); d = A(q,5:7)/2; lo = c-d; hi = c+d;
  fc = { [lo(1) lo(2) lo(3); lo(1) hi(2) lo(3); lo(1) hi(2) hi(3); lo(1) lo(2) hi(3)];   % x-
         [hi(1) lo(2) lo(3); hi(1) hi(2) lo(3); hi(1) hi(2) hi(3); hi(1) lo(2) hi(3)];   % x+
         [lo(1) lo(2) lo(3); hi(1) lo(2) lo(3); hi(1) lo(2) hi(3); lo(1) lo(2) hi(3)];   % y-
         [lo(1) hi(2) lo(3); hi(1) hi(2) lo(3); hi(1) hi(2) hi(3); lo(1) hi(2) hi(3)];   % y+
         [lo(1) lo(2) lo(3); hi(1) lo(2) lo(3); hi(1) hi(2) lo(3); lo(1) hi(2) lo(3)];   % z-
         [lo(1) lo(2) hi(3); hi(1) lo(2) hi(3); hi(1) hi(2) hi(3); lo(1) hi(2) hi(3)] }; % z+
  for k = 1:6
    r = r + 1; Q = fc{k}; V(4*r-3:4*r,:) = Q; K(r,:) = round(1e3*[min(Q) max(Q)]); B(r) = A(q,1);
  end
end
[~,~,ic] = unique(K,'rows'); cnt = accumarray(ic,1); keep = find(cnt(ic) == 1);
F = reshape(1:4*numel(keep), 4, []).'; blk = B(keep);
Vk = zeros(4*numel(keep),3); for j = 1:numel(keep), Vk(4*j-3:4*j,:) = V(4*keep(j)-3:4*keep(j),:); end
V = Vk;
end
