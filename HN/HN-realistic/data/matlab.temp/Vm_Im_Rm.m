T = data(find(data(1:end-1,2)<-10&data(2:end,2)>=-10),1);

subplot(3,1,1);
plot(data(:,1),data(:,2));
zoom on;
title('Membrane Potential');
ylabel('V_m (mV)');
a = axis;
axis([x a(3) a(4)]);

subplot(3,1,2);
plot(data(:,1),data(:,3));
zoom on;
title('Membrane Current');
ylabel('I_m (nA)');
a = axis;
axis([x a(3) a(4)]);

subplot(3,1,3);
plot(T(2:end),1./diff(T));
zoom on;
title('Firing rate');
ylabel('Rate (Hz)');
xlabel('Time (s)');
a = axis;
axis([x a(3) a(4)]);
