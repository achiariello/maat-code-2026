function make_fig09_layers()
%MAKE_FIG09_LAYERS  Figure 9: subdivision through the thickness near the air gap
%   for the meshes with three (984 cells), six (2400 cells) and ten layers (4960 cells).
%   Data: data/team10/meshes/mesh_C_{984,2400,4960}cells_{3,6,10}layers.csv
P = maat_setup(); H = team10_helpers();
files = {'mesh_C_984cells_3layers.csv',3,984; 'mesh_C_2400cells_6layers.csv',6,2400; 'mesh_C_4960cells_10layers.csv',10,4960};
fig = figure('Units','inches','Position',[1 1 7.4 2.9],'Color','w');
tiledlayout(1,3,'TileSpacing','compact','Padding','compact');
for i = 1:3
  A = maat_read(fullfile(P.data,'team10','meshes',files{i,1}));
  ax = nexttile; hold(ax,'on'); axis(ax,'equal'); H.section(ax, A, [-2.2 10], [56 64.5], 0.7, [1 2]);
  title(ax, sprintf('%d layers (%d cells)', files{i,2}, files{i,3}), 'FontWeight','normal','FontSize',8);
  xlabel(ax,'$x$ (mm)','FontSize',7); ylabel(ax,'$z$ (mm)','FontSize',7);
end
maat_save(fig, P, 'fig09_layers');
end
