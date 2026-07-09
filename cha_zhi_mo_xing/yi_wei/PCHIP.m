%% PCHIP 插值
clear;clc;

x=[1 2 4 5 7];
y=[2 3 6 5 8];

xx=linspace(min(x),max(x),300);

yy=pchip(x,y,xx);

figure
plot(x,y,'ro','MarkerFaceColor','r')
hold on
plot(xx,yy,'LineWidth',2)

title('PCHIP 插值')
grid on


% PCHIP
%     适用于：
%         （数据代表物理真实量）
%         温度
%         人口
%         GDP
%         PM2.5
%         重金属浓度
%         降雨量