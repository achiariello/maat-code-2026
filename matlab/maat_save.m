function maat_save(fig, P, name)
%MAAT_SAVE  Save figure FIG as figures/<name>.png (300 dpi) and .pdf (vector).
exportgraphics(fig, fullfile(P.figs, [name '.png']), 'Resolution', 300);
exportgraphics(fig, fullfile(P.figs, [name '.pdf']), 'ContentType', 'vector');
end
