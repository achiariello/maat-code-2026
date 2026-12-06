function M = ring_mixed_mesh(h_mm, na)
%RING_MIXED_MESH  Mixed brick/prism mesh of the laminated ring (cross-section polygons).
%
%   M = RING_MIXED_MESH(h_mm, na) returns the 2-D cell polygons of the ring
%   r1 = 40 mm <= r <= r2 = 50 mm used in the Gyselinck-Dular test case
%   (Section "Laminated ring" of the paper).  The ring is meshed with a square
%   grid of step h_mm; the bricks that are crossed by the chord polygons
%   (inner and outer regular na-gons inscribed in the circles r1 and r2) are
%   cut and replaced by convex prisms with the same axial height.
%
%   Output (struct):
%     M.poly   cell array of Nx2 polygon vertices [mm], counter-clockwise
%     M.isbrick logical vector, true for uncut square bricks
%     M.polyOuter, M.polyInner   chord polygons [mm]
%
%   This file contains geometry only (no solver).  The meshes shipped in
%   data/laminated_ring/meshes/ were produced with it.

r1 = 40; r2 = 50;                        % mm
tj = 2*pi*(0:na-1)/na;
Qo = r2*[cos(tj); sin(tj)].';            % outer chord polygon (CCW)
Qi = r1*[cos(tj); sin(tj)].';            % inner chord polygon (CCW)
h  = h_mm;
rmin = r1*cos(pi/na);                    % radius of the inscribed circle of Qi
n_ = ceil(r2/h);
edges = (-n_*h):h:(n_*h);
polys = cell(0,1); isbr = false(0,1);
for ix = 1:numel(edges)-1
  for iy = 1:numel(edges)-1
    x0 = edges(ix); x1 = edges(ix+1); y0 = edges(iy); y1 = edges(iy+1);
    cen = [(x0+x1)/2 (y0+y1)/2];
    cr = [x0 y0; x1 y0; x1 y1; x0 y1];
    if max(hypot(cr(:,1),cr(:,2))) < rmin, continue; end     % fully inside the hole
    if hypot(max(abs(cen(1))-h/2,0), max(abs(cen(2))-h/2,0)) > r2, continue; end % outside
    P = cr;
    for j = 1:na
      P = clip2(P, Qo(j,:), Qo(mod(j,na)+1,:), +1);
      if isempty(P), break; end
    end
    if isempty(P), continue; end
    inter = P;
    for j = 1:na
      inter = clip2(inter, Qi(j,:), Qi(mod(j,na)+1,:), +1);
      if isempty(inter), break; end
    end
    if isempty(inter) || parea(inter) < 1e-12*h^2
      pcs = {P};                        % does not touch the hole
    else
      act = [];
      for j = 1:na
        e_ = Qi(mod(j,na)+1,:) - Qi(j,:);
        gj = e_(1)*(P(:,2)-Qi(j,2)) - e_(2)*(P(:,1)-Qi(j,1));
        if min(gj) < -1e-14*h*h, act(end+1) = j; end %#ok<AGROW>
      end
      ai = parea(inter); single = 0;
      for j = act
        Pj = clip2(P, Qi(j,:), Qi(mod(j,na)+1,:), +1);
        if ~isempty(Pj) && abs(parea(Pj)-ai) < 1e-11*h^2, single = j; break; end
      end
      if single > 0, act = single; end
      rem = P; pcs = {};
      for j = act
        out = clip2(rem, Qi(j,:), Qi(mod(j,na)+1,:), -1);
        if ~isempty(out) && parea(out) > 1e-10*h^2, pcs{end+1} = out; end %#ok<AGROW>
        rem = clip2(rem, Qi(j,:), Qi(mod(j,na)+1,:), +1);
        if isempty(rem) || parea(rem) < 1e-12*h^2, break; end
      end
    end
    if numel(pcs)==1 && size(pcs{1},1)==4 && abs(parea(pcs{1})-h^2) < 1e-9*h^2
      polys{end+1,1} = pcs{1}; isbr(end+1,1) = true; %#ok<AGROW>
    else
      for k = 1:numel(pcs), polys{end+1,1} = pcs{k}; isbr(end+1,1) = false; end %#ok<AGROW>
    end
  end
end
[~, ord] = sort(double(~isbr));        % bricks first, then cut prisms
M.poly = polys(ord); M.isbrick = isbr(ord);
M.polyOuter = Qo; M.polyInner = Qi; M.h_mm = h_mm; M.na = na;
end

function Q = clip2(P, a, b, s)
% Sutherland-Hodgman: part of polygon P on the left (s=+1) / right (s=-1) of a->b
m = size(P,1); ex = b(1)-a(1); ey = b(2)-a(2);
g = s*(ex*(P(:,2)-a(2)) - ey*(P(:,1)-a(1))); Q = zeros(0,2);
for i = 1:m
  j = mod(i,m)+1; gi = g(i); gj = g(j);
  if gi >= 0, Q(end+1,:) = P(i,:); end %#ok<AGROW>
  if (gi>0 && gj<0) || (gi<0 && gj>0)
    tt = gi/(gi-gj); Q(end+1,:) = P(i,:) + tt*(P(j,:)-P(i,:)); %#ok<AGROW>
  end
end
if size(Q,1) > 1
  keep = true(size(Q,1),1);
  for i = 1:size(Q,1), j = mod(i,size(Q,1))+1; if norm(Q(i,:)-Q(j,:)) < 1e-10, keep(i) = false; end, end
  Q = Q(keep,:);
end
if size(Q,1) < 3, Q = zeros(0,2); end
end

function A = parea(P)
x = P(:,1); y = P(:,2); A = 0.5*abs(sum(x.*y([2:end 1]) - x([2:end 1]).*y));
end
