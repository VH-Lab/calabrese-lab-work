E_k = -0.070; E_Na = 0.045; E_Ca = 0.135; E_h = -0.021;

subplot(4,1,1);
plot(data(:,1),data(:,2));
zoom on;
title('Soma Membrane Voltage');
ylabel('Voltage (V)');
%xlabel('Time (s)');

input('hit return when zoomed okay');

a = axis; x = a(1:2);

subplot(4,1,2);
plot(data(:,1),data(:,4).*(data(:,2)-E_k));
a = axis; axis([ x a(3:4)]);
%title('I_{K1}');
ylabel('I_{K1} (A)');
%xlabel('Time (s)');

subplot(4,1,3);
plot(data(:,1),data(:,5).*(data(:,2)-E_k));
a = axis; axis([ x a(3:4)]);
%title('I_{K2}');
ylabel('I_{K2} (A)');
%xlabel('Time (s)');

subplot(4,1,4);
plot(data(:,1),data(:,6).*(data(:,2)-E_k));
a = axis; axis([ x a(3:4)]);
%title('I_A');
ylabel('I_A (A)');
xlabel('Time (s)');
