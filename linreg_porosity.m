%data
phi = [0.15 0.2 0.25 0.3 0.35];
cw  = [1.303 1.206 1.109 1.012 0.895];
%linear regression
mdl = fitlm(phi,cw)
%plot
figure
scatter(phi,cw,60,'k','filled')
hold on
x = linspace(min(phi),max(phi),100);
y = predict(mdl,x');
plot(x,y,'k','LineWidth',1.5)
xlabel('Porosität \phi')
ylabel('Widerstandsbeiwert c_w')
% Rand
set(gca,'LineWidth',1.0)
set(gca,'FontSize',12)
%export plot
exportgraphics(gcf,'porosity_regression.pdf','ContentType','vector')