%% ==========================================================
% 名称：三维曲面图（Surf）
%
% 适用：
% ✓ 地形
% ✓ 温度场
% ✓ 污染浓度
% ✓ 高程
%
% 需要修改（★★★★★）
% ① 数据读取
% ② 插值方法
% ③ 图标题
% ④ Colorbar名称
%
% 基本不用修改（★★★★★）
% surf
% shading interp
% view
% colorbar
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

%% ========= 第四步：绘制三维图 =========

figure('Color','w')

surf(X,Y,Z)

shading interp

colormap(jet)

cb=colorbar;
ylabel(cb,'数据值');

title('三维空间分布图')

xlabel('X坐标')

ylabel('Y坐标')

zlabel('数据值')

view(45,30)

grid on

axis tight

%% ========= 第五步：叠加采样点 =========

hold on

plot3(x,y,z,'k.','MarkerSize',10)

hold off