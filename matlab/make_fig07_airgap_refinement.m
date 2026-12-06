function make_fig07_airgap_refinement()
%MAKE_FIG07_AIRGAP_REFINEMENT  Figure 7: refinement of the mesh near the 0.5 mm air gap.
%   Upper-right corner of the plate and flange (x-z section, first layer in y) for
%   mesh A (1608 cells), B (1920 cells) and C (2400 cells).
%   Data: data/team10/meshes/mesh_{A,B,C}_*_6layers.csv
P = maat_setup(); H = team10_helpers(); RED = [0.753 0.224 0.169];
files = {'mesh_A_1608cells_6layers.csv','A','1608 cells'; 'mesh_B_1920cells_6layers.csv','B','1920 cells'; 'mesh_C_2400cells_6layers.csv','C','2400 cells'};
notes = {{'flange cell next to the gap: 14.85 mm','plate cell 25.3 mm tall: not aligned','with the flange layers'}, ...
         {'flange cell next to the gap: 14.85 mm','plate layers aligned with the','flange layers across the gap'}, ...
         {'flange cells next to the gap: 4 $\times$ 2 mm','plate layers aligned with the','flange layers across the gap'}};
fig = figure('Units','inches','Position',[1 1 7.4 4.4],'Color','w');
tl = tiledlayout(2,3,'TileSpacing','compact','Padding','compact'); tl.TileSpacing = 'compact';
top = gobjects(1,3); bot = gobjects(1,3);
for i = 1:3, top(i) = nexttile(i); end
for i = 1:3, bot(i) = nexttile(3+i); end
for i = 1:3
  A = maat_read(fullfile(P.data,'team10','meshes',files{i,1}));
  hold(top(i),'on'); axis(top(i),'equal'); H.section(top(i), A, [-3 34], [56 64.8], 0.5, [1 2]);
  rectangle(top(i),'Position',[-2.2 56.1 12.2 8.4],'EdgeColor',RED,'LineStyle','--','LineWidth',0.7);
  title(top(i), sprintf('Mesh %s (%s)', files{i,2}, files{i,3}), 'FontWeight','normal','FontSize',8);
  xlabel(top(i),'$x$ (mm)','FontSize',7); if i==1, ylabel(top(i),'$z$ (mm)','FontSize',7); end
  hold(bot(i),'on'); axis(bot(i),'equal'); H.section(bot(i), A, [-2.2 10], [55.2 64.5], 0.7, [1 2]);
  H.arrow(bot(i),[1.6 58.6],[2.1 58.6],RED,true); text(bot(i),2.5,58.0,'0.5 mm gap','FontSize',6,'Color',RED);
  xlabel(bot(i), [{'$x$ (mm)'}, notes{i}], 'FontSize', 6.3); ylabel(bot(i),'$z$ (mm)','FontSize',7);
end
annotation(fig,'textbox',[0.01 0.955 0.9 0.04],'String','(a) Upper-right corner of the plate and flange ($x$--$z$ section, first layer in $y$)','EdgeColor','none','FontSize',8,'Interpreter','latex');
annotation(fig,'textbox',[0.01 0.50 0.9 0.04],'String','(b) Detail of the plate end across the 0.5 mm air gap (region dashed in (a))','EdgeColor','none','FontSize',8,'Interpreter','latex');
maat_save(fig, P, 'fig07_airgap_refinement');
end
