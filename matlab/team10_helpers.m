function h = team10_helpers()
%TEAM10_HELPERS  Drawing helpers shared by the TEAM Problem 10 geometry/mesh figures.
%   h = TEAM10_HELPERS() returns a struct of function handles:
%     h.color(blockId)                 fill colour of a mesh block
%     h.section(ax, A, xl, zl, lw, blocks)   x-z section (first y layer) of a mesh
%     h.arrow(ax, p0, p1, color, twoHeads)   arrow in data coordinates
%     h.roundsq(cx, cy, half, R, n)    outline of a rounded square
h.color   = @block_color;
h.section = @draw_section;
h.arrow   = @draw_arrow;
h.roundsq = @rounded_square;
end

function c = block_color(b)
GC = [0.620 0.792 0.882;   % 1 plate
      0.992 0.831 0.620;   % 2 right channel, upper flange
      0.992 0.831 0.620;   % 3 right channel, lower flange
      0.631 0.851 0.608;   % 4 left channel, upper flange
      0.631 0.851 0.608;   % 5 left channel, lower flange
      0.992 0.831 0.620;   % 6 right leg
      0.631 0.851 0.608];  % 7 left leg
c = GC(b,:);
end

function draw_section(ax, A, xl, zl, lw, blocks)
% A: [block cx cy cz dx dy dz]; draws the first layer of cells in y (cy > 0 closest to 0)
if nargin < 6, blocks = []; end
ymin = min(A(A(:,3) > 0, 3)); S = A(abs(A(:,3)-ymin) < 1e-6, :);
if ~isempty(blocks), S = S(ismember(S(:,1), blocks), :); end
for b = unique(S(:,1)).'
  R = S(S(:,1) == b, :);
  X = [R(:,2)-R(:,5)/2, R(:,2)+R(:,5)/2, R(:,2)+R(:,5)/2, R(:,2)-R(:,5)/2].';
  Z = [R(:,4)-R(:,7)/2, R(:,4)-R(:,7)/2, R(:,4)+R(:,7)/2, R(:,4)+R(:,7)/2].';
  patch(ax, 'XData', X, 'YData', Z, 'FaceColor', block_color(b), 'EdgeColor', 'k', 'LineWidth', lw);
end
xlim(ax, xl); ylim(ax, zl);
end

function draw_arrow(ax, p0, p1, col, two)
% arrow in data coordinates (axes should have equal aspect); head length ~ 4.5 % of the x range
if nargin < 4 || isempty(col), col = 'k'; end
if nargin < 5, two = false; end
xl = xlim(ax); d = p1(:).' - p0(:).'; n = norm(d); u = d/n; v = [-u(2) u(1)];
L = min(0.018*diff(xl), 0.45*n); w = 0.4*L;
plot(ax, [p0(1) p1(1)], [p0(2) p1(2)], '-', 'Color', col, 'LineWidth', 0.5);
tip = p1(:).'; patch(ax, 'XData', [tip(1) tip(1)-L*u(1)+w*v(1) tip(1)-L*u(1)-w*v(1)], ...
    'YData', [tip(2) tip(2)-L*u(2)+w*v(2) tip(2)-L*u(2)-w*v(2)], 'FaceColor', col, 'EdgeColor', col, 'LineWidth', 0.3);
if two
  tip = p0(:).'; patch(ax, 'XData', [tip(1) tip(1)+L*u(1)+w*v(1) tip(1)+L*u(1)-w*v(1)], ...
      'YData', [tip(2) tip(2)+L*u(2)+w*v(2) tip(2)+L*u(2)-w*v(2)], 'FaceColor', col, 'EdgeColor', col, 'LineWidth', 0.3);
end
end

function pts = rounded_square(cx, cy, half, R, n)
if nargin < 5, n = 40; end
t = linspace(0, pi/2, n); pts = zeros(0,2);
S = [1 1 0; -1 1 pi/2; -1 -1 pi; 1 -1 3*pi/2];
for k = 1:4
  ccx = cx + S(k,1)*(half-R); ccy = cy + S(k,2)*(half-R); ang = S(k,3) + t;
  pts = [pts; ccx + R*cos(ang(:)), ccy + R*sin(ang(:))]; %#ok<AGROW>
end
end
