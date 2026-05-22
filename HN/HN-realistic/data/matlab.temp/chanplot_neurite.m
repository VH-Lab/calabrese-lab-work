
E_k = -0.060; E_Na = 0.045; E_Ca = 0.135; E_h = -0.021;

subplot(9,1,1);
plot(data(:,1),data(:,2)); zoom on;
title('Neurite Membrane Voltage'); ylabel('Voltage (V)'); % xlabel('Time (s)');

input('hit return when zoomed okay');

a = axis; x = a(1:2);

subplot(9,1,2);
plot(data(:,1),data(:,4).*(data(:,2)-E_k));
a = axis; axis([ x a(3:4)]);
%title('I_K1');
ylabel('I_{K1} (A)');
%xlabel('Time (s)');

subplot(9,1,3);
plot(data(:,1),data(:,5).*(data(:,2)-E_k));
a = axis; axis([ x a(3:4)]);
%title('I_A');
ylabel('I_{A} (A)');
%xlabel('Time (s)');

subplot(9,1,4);
plot(data(:,1),data(:,6).*(data(:,2)-E_k));
a = axis; axis([ x a(3:4)]);
%title('I_K2');
ylabel('I_{K2} (A)');
%xlabel('Time (s)');

subplot(9,1,5);
plot(data(:,1),data(:,7).*(data(:,2)-E_Na));
a = axis; axis([ x a(3:4)]);
%title('I_{Na}');
ylabel('I_{Na} (A)');
%xlabel('Time (s)');

subplot(9,1,6);
plot(data(:,1),data(:,8).*(data(:,2)-E_h));
a = axis; axis([ x a(3:4)]);
%title('I_{h}');
ylabel('I_{h} (A)');
%xlabel('Time (s)');

subplot(9,1,7);
plot(data(:,1),data(:,9).*(data(:,2)-E_Na));
a = axis; axis([ x a(3:4)]);
%title('I_{P}');
ylabel('I_{P} (A)');
%xlabel('Time (s)');

subplot(9,1,8);
plot(data(:,1),data(:,10).*(data(:,2)-E_Ca));
a = axis; axis([ x a(3:4)]);
%title('I_{CaF}');
ylabel('I_{CaF} (A)');
%xlabel('Time (s)');

subplot(9,1,9);
plot(data(:,1),data(:,11).*(data(:,2)-E_Ca));
a = axis; axis([ x a(3:4)]);
%title('I_{CaS}');
ylabel('I_{CaS} (A)');
xlabel('Time (s)');

