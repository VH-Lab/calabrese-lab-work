

subplot(4,3,1);
hold off;
x = data(2,1)*(1:501);
plot(x,sp_neurite{13})
hold on;
plot(x,sp_neurite{14},'r')
plot(x,sp_neurite{15},'k')
a = axis;
axis([x(1) x(end) a(3) a(4)]);
zoom on;

subplot(4,3,2);
hold off;
x = data(2,1)*(1:501);
plot(x,sp_neurite{16})
hold on;
plot(x,sp_neurite{17},'r')
plot(x,sp_neurite{18},'k')
a = axis;
axis([x(1) x(end) a(3) a(4)]);
zoom on;

subplot(4,3,3);
hold off;
x = data(2,1)*(1:501);
plot(x,sp_neurite{19})
hold on;
plot(x,sp_neurite{20},'r')
plot(x,sp_neurite{21},'k')
a = axis;
axis([x(1) x(end) a(3) a(4)]);
zoom on;

subplot(4,3,7);
hold off;
x = data(2,1)*(1:501);
plot(x,sp_neurite{13})
hold on;
plot(x,sp_neurite{16},'r')
plot(x,sp_neurite{19},'k')
a = axis;
axis([x(1) x(end) a(3) a(4)]);
zoom on;

subplot(4,3,8);
hold off;
x = data(2,1)*(1:501);
plot(x,sp_neurite{14})
hold on;
plot(x,sp_neurite{17},'r')
plot(x,sp_neurite{20},'k')
a = axis;
axis([x(1) x(end) a(3) a(4)]);
zoom on;

subplot(4,3,9);
hold off;
x = data(2,1)*(1:501);
plot(x,sp_neurite{15})
hold on;
plot(x,sp_neurite{18},'r')
plot(x,sp_neurite{21},'k')
a = axis;
axis([x(1) x(end) a(3) a(4)]);
zoom on;

