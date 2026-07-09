%% spline 三次样条插值

clear;clc;

x=[1 2 4 5 7];
y=[2 3 6 5 8];

xx=linspace(min(x),max(x),300);

yy=spline(x,y,xx);

figure
plot(x,y,'ro','MarkerFaceColor','r')
hold on
plot(xx,yy,'b','LineWidth',2)

title('Spline 三次样条插值')
grid on

% spline
% │      适用于：
% │        曲线拟合
% |        机械运动
% |        机器人轨迹
% |        CAD曲线
% │        平滑曲线
% |   缺点：很光滑，但会过冲，目标不保持真实