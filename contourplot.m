phi = [0 0.2325 0.0525 0.1025 0.13 0.07 0.1125 0.1125 0.1125 0.1125 0.1125 0.15 0.2 0.25 0.3 0.35];
Rnorm = [0 0.579 0.264 0.374 0.741 0.816 0.384 0.526 0.674 0.743 0.816 0.585 0.589 0.592 0.594 0.593];
cw = [1.576 1.141 1.458 1.356 1.354 1.458 1.333 1.362 1.384 1.389 1.357 1.303 1.206 1.109 1.012 0.895];

% Figure
figure('Color','w')

% Scatter Plot mit Farbskala
scatter(phi, Rnorm, 120, cw, 'filled', ...
        'MarkerEdgeColor','k', ...
        'LineWidth',0.6)

% Farbskala
colormap(parula)
c = colorbar;
c.Label.String = 'Widerstandsbeiwert c_w';

% Achsenbeschriftung
xlabel('Porosität \phi')
ylabel('Verteilungsparameter R_{norm}')

% Achsenoptik
box on
grid on
axis tight

% Rand
set(gca,'LineWidth',1.0)
set(gca,'FontSize',12)

%Export
exportgraphics(gcf,'scatter.pdf','ContentType','vector')