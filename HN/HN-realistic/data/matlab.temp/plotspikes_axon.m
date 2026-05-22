

subplot(4,3,1);
hold off;
x = data(2,1)*(1:501);
plot(x,sp_axon{13})
hold on;
plot(x,sp_axon{14},'r')
plot(x,sp_axon{15},'k')
a = axis;
axis([x(1) x(end) a(3) a(4)]);
zoom on;

subplot(4,3,2);
hold off;
x = data(2,1)*(1:501);
plot(x,sp_axon{16})
hold on;
plot(x,sp_axon{17},'r')
plot(x,sp_axon{18},'k')
a = axis;
axis([x(1) x(end) a(3) a(4)]);
zoom on;

subplot(4,3,3);
hold off;
x = data(2,1)*(1:501);
plot(x,sp_axon{19})
hold on;
plot(x,sp_axon{20},'r')
plot(x,sp_axon{21},'k')
a = axis;
axis([x(1) x(end) a(3) a(4)]);
zoom on;

subplot(4,3,7);
hold off;
x = data(2,1)*(1:501);
plot(x,sp_axon{13})
hold on;
plot(x,sp_axon{16},'r')
plot(x,sp_axon{19},'k')
a = axis;
axis([x(1) x(end) a(3) a(4)]);
zoom on;

subplot(4,3,8);
hold off;
x = data(2,1)*(1:501);
plot(x,sp_axon{14})
hold on;
plot(x,sp_axon{17},'r')
plot(x,sp_axon{20},'k')
a = axis;
axis([x(1) x(end) a(3) a(4)]);
zoom on;

subplot(4,3,9);
hold off;
x = data(2,1)*(1:501);
plot(x,sp_axon{15})
hold on;
plot(x,sp_axon{18},'r')
plot(x,sp_axon{21},'k')
a = axis;
axis([x(1) x(end) a(3) a(4)]);
zoom on;

