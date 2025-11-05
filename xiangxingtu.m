%% 数据 (表5)
problems = {'TA01','TA11','TA21','TA31','TA41','TA51'};

Best_AGMRL = [1103 1149 1480 1298 1644 1714];
Mav_AGMRL  = [1117.8 1173.2 1525.7 1340.9 1694.3 1766.3];

Best_RGMRL = [1103 1158 1495 1325 1667 1735];
Mav_RGMRL  = [1131.2 1188.6 1524.2 1368.7 1705.2 1763.4];

Best_QAGMR = [1153.5 1185 1522 1387 1699.5 1785.5];
Mav_QAGMR  = [11840.4 1217.2 1571.1 1405.5 1730.4 1809.6]; % 注意：这里可能是表格输入错误

%% 绘制 Best 折线图
figure('Color','w');
plot(Best_AGMRL,'-s','LineWidth',1.8); hold on;
plot(Best_RGMRL,'-o','LineWidth',1.8);
plot(Best_QAGMR,'-^','LineWidth',1.8);
xticks(1:6); xticklabels(problems);
xlabel('Problem'); ylabel('Best'); title('Comparison of Best');
legend('AGMRL','R-GMRL','Q-AGMRL','Location','NorthWest'); grid on;

%% 绘制 Mav 折线图
figure('Color','w');
plot(Mav_AGMRL,'-s','LineWidth',1.8); hold on;
plot(Mav_RGMRL,'-o','LineWidth',1.8);
plot(Mav_QAGMR,'-^','LineWidth',1.8);
xticks(1:6); xticklabels(problems);
xlabel('Problem'); ylabel('Mav'); title('Comparison of Mav');
legend('AGMRL','R-GMRL','Q-AGMRL','Location','NorthWest'); grid on;
