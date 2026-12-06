function [ref, curves, S, col] = laminated_ring_data()
%LAMINATED_RING_DATA  Load the laminated-ring data set (reference and mixed-mesh curves).
%   ref     [f_Hz n t/T flux/static]   semi-analytical reference (n = 0 and n = 2 lamination models)
%   curves  cell array, one matrix [f_Hz t/T lambda/Ifl_static] per mesh (h = 3, 2, 1.5, 1 mm)
%   S       table of the meshes (h_mm, cells, bricks, cut_prisms, static flux / exact)
%   col     colours of the four meshes
P = maat_setup(); D = fullfile(P.data,'laminated_ring');
ref = maat_read(fullfile(D,'gd2004_ref_lin_n0_n2.csv'), 1);
S = readtable(fullfile(D,'summary_mixed_meshes.csv'));
curves = cell(1, height(S));
for k = 1:height(S)
  curves{k} = maat_read(fullfile(D, sprintf('curves_mixed_h%g.csv', S.h_mm(k))), 1);
end
col = [0.000 0.447 0.698; 0.000 0.620 0.451; 0.902 0.624 0.000; 0.835 0.369 0.000];
end
