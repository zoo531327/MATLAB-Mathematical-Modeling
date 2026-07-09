%% interp1 一维线性插值

clear;clc;

x = [1 2 4 5 7];
y = [2 3 6 5 8];

xx = linspace(min(x),max(x),200);

yy = interp1(x,y,xx,'linear');

figure
plot(x,y,'ro','MarkerFaceColor','r')
hold on
plot(xx,yy,'b-','LineWidth',2)

title('线性插值')
xlabel('x')
ylabel('y')
grid on

%% interp1
% │      适用于：
% │      ✓ 缺失数据
% │      ✓ 时间序列
% │      ✓ 一维数据