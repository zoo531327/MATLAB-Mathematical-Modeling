%% ==========================================================
% 名称：二维散点插值（griddata）
%
% 适用场景：
% ① 地形高程插值
% ② 温度空间分布
% ③ PM2.5浓度
% ④ 重金属污染
% ⑤ 降雨量空间分布
%
% 输入：
% x —— X坐标
% y —— Y坐标
% z —— 每个点对应的数据值
%
% 输出：
% Z —— 插值后的规则网格
%
% 常用方法：
% 'nearest' 最近邻
% 'linear' 线性
% 'natural' 自然邻域（推荐）
% 'v4'      薄板样条（论文最常见）
%
% 需要修改：
% ① 数据读取
% ② 插值方法
% ③ 图标题
% ④ colorbar说明
%
% 基本不用修改：
% figure
% contourf
% colorbar
% axis equal
% shading interp
%
%% ==========================================================

clear
clc
close all

%% ====== 第一步：读取数据 ======

filename='yourData.xlsx';

A=readmatrix(filename);

x=A(:,1);
y=A(:,2);
z=A(:,3);

%% ====== 第二步：建立规则网格 ======

xi=linspace(min(x),max(x),200);

yi=linspace(min(y),max(y),200);

[X,Y]=meshgrid(xi,yi);

%% ====== 第三步：二维插值 ======

Z=griddata(x,y,z,X,Y,'v4');  %%此处修改方法

%% ====== 第四步：二维分布图 ======

figure('Color','w');

contourf(X,Y,Z,30,'LineColor','none');

shading interp

colormap(jet)

cb=colorbar;

ylabel(cb,'数据值');

title('二维空间分布图');

xlabel('X');

ylabel('Y');

axis equal

axis tight

%% ====== 第五步：叠加采样点 ======

hold on

plot(x,y,'k.','MarkerSize',6)

hold off