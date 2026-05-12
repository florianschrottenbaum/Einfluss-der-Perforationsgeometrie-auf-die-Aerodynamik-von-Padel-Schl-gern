%data
rnorm = [0.384 0.526 0.674 0.743 0.816];
cw  = [1.333 1.362 1.384 1.389 1.357];
%linear regression
mdl = fitlm(rnorm,cw)
%plot
figure
scatter(rnorm,cw,60,'k','filled')
hold on
x = linspace(min(rnorm),max(rnorm),100);
y = predict(mdl,x');
plot(x,y,'k','LineWidth',1.5)
xlabel('Verteilungsparameter R_{norm}')
ylabel('Widerstandsbeiwert c_w')
% Rand
set(gca,'LineWidth',1.0)
set(gca,'FontSize',12)
%export plot
exportgraphics(gcf,'distribution_regression.pdf','ContentType','vector')