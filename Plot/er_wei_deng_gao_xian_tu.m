%% ==========================================================
% 名称：二维等高线图（Contourf）
%
% 适用：
% ✓ 地形图
% ✓ 温度分布
% ✓ PM2.5
% ✓ 重金属浓度
% ✓ 降雨量
%
% 需要修改（★★★★★）
% ① 数据读取
% ② 插值方法
% ③ 图标题
% ④ Colorbar名称
%
% 基本不用修改（★★★★★）
% figure
% contourf
% colormap
% colorbar
% axis equal
%
%% ==========================================================

clear
clc
close all

%% ========= 第一步：读取数据 =========

filename='yourData.xlsx';

A=readmatrix(filename);

x=A(:,1);
y=A(:,2);
z=A(:,3);

%% ========= 第二步：建立规则网格 =========

xi=linspace(min(x),max(x),200);
yi=linspace(min(y),max(y),200);

[X,Y]=meshgrid(xi,yi);

%% ========= 第三步：二维插值 =========

Z=griddata(x,y,z,X,Y,'v4');

%% ========= 第四步：绘制二维图 =========

figure('Color','w');

contourf(X,Y,Z,30,'LineColor','none');
% 如果想显示等高线：
% contourf(X,Y,Z,30)

colormap(jet)

cb=colorbar;
ylabel(cb,'数据值');

title('二维空间分布图');

xlabel('X坐标');
ylabel('Y坐标');

axis equal
axis tight

%% ========= 第五步：叠加采样点 =========

hold on

plot(x,y,'k.','MarkerSize',8)

hold off