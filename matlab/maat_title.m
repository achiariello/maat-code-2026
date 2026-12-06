function maat_title(ax, str)
%MAAT_TITLE  Left-aligned, non-bold panel title.
t = title(ax, str, 'FontWeight', 'normal', 'FontSize', 8);
ax.TitleHorizontalAlignment = 'left';
if nargout > 0, end %#ok<VUNUS>
end
