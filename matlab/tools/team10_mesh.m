function C = team10_mesh(variant, nl, ny)
%TEAM10_MESH  Voxel meshes of TEAM Problem 10 used in the paper.
%
%   C = TEAM10_MESH(variant, nl, ny)
%
%   variant : 'base'      mesh A (1608 cells for nl = 6)
%             'plateends' mesh B (1920 cells for nl = 6)
%             'gapfine'   mesh C (2400 cells for nl = 6)
%   nl      : number of layers through the 3.2 mm thickness (3, 6 or 10)
%   ny      : cells along y over the 50 mm width (default 4)
%
%   C is an N-by-7 matrix, one row per brick:  [block cx cy cz dx dy dz]  (mm)
%   block ids: 1 plate, 2/3 right channel (upper/lower flange), 4/5 left
%   channel (upper/lower flange), 6 right leg, 7 left leg.
%
%   Geometry only (no solver).  Dimensions as in Fig. 5 of the paper.
if nargin < 3, ny = 4; end
if nargin < 2, nl = 6; end
THIN = struct();
THIN.n3  = [0.8 1; 1.6 1; 0.8 1];
THIN.n6  = [0.4 1; 0.6 4; 0.4 1];
THIN.n10 = [0.1 1; 0.2 1; 0.3 1; 0.4 1; 0.6 2; 0.4 1; 0.3 1; 0.2 1; 0.1 1];
tl = @(o) axis_(THIN.(sprintf('n%d', nl)), o);
ly = axis_([50/ny ny], -25);
fine = strcmp(variant, 'gapfine');
if strcmp(variant, 'base')
  lz1 = axis_([126.4/5 5], -63.2);
else
  lz1 = cat_({tl(-63.2), axis_([20 6], -60), tl(60)});
end
C = grid_(tl(-1.6), ly, lz1, 1);
if fine
  wdx = cat_({axis_([2 4], 2.1), axis_([21.7/3 3], 10.1), axis_([20 1], 31.8), axis_([70.3/4 4], 51.8)});
  wsx = cat_({axis_([70.3/4 4], -122.1), axis_([20 1], -51.8), axis_([21.7/3 3], -31.8), axis_([2 4], -10.1)});
else
  wdx = cat_({axis_([29.7/2 2], 2.1), axis_([20 1], 31.8), axis_([70.3/4 4], 51.8)});
  wsx = cat_({axis_([70.3/4 4], -122.1), axis_([20 1], -51.8), axis_([29.7/2 2], -31.8)});
end
C = [C; grid_(wdx, ly, tl(60), 2); grid_(wdx, ly, tl(-63.2), 3)];
C = [C; grid_(wsx, ly, tl(60), 4); grid_(wsx, ly, tl(-63.2), 5)];
lzl = cat_({tl(-63.2), axis_([120/5 5], -60), tl(60)});
C = [C; grid_(tl(122.1), ly, lzl, 6); grid_(tl(-125.3), ly, lzl, 7)];
end

function e = axis_(parts, o)
% edges: o, then parts(k,2) steps of width parts(k,1) for every row k
e = o;
for k = 1:size(parts,1)
  for q = 1:parts(k,2), e(end+1) = e(end) + parts(k,1); end %#ok<AGROW>
end
end

function e = cat_(axs)
e = axs{1};
for k = 2:numel(axs), e = [e axs{k}(2:end)]; end %#ok<AGROW>
end

function A = grid_(ax_, ay, az, blk)
nx = numel(ax_)-1; ny = numel(ay)-1; nz = numel(az)-1;
A = zeros(nx*ny*nz, 7); r = 0;
for i = 1:nx
  for j = 1:ny
    for k = 1:nz
      r = r + 1;
      A(r,:) = [blk, (ax_(i)+ax_(i+1))/2, (ay(j)+ay(j+1))/2, (az(k)+az(k+1))/2, ...
                ax_(i+1)-ax_(i), ay(j+1)-ay(j), az(k+1)-az(k)];
    end
  end
end
end
