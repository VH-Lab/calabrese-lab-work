

subplot(2,1,1); plot(data(:,1),data(:,2)); zoom on;
title('Soma voltage in response to a -1nA, 0.3 s pulse');
xlabel('Time (s)'); ylabel('Voltage (V)');

subplot(2,2,3);plot(data(:,1),data(:,4));hold on;plot(data(:,1),data(:,2),'r');
               zoom on;
title('Spike close-up (axon large, soma small)');
xlabel('Time (s)'); ylabel('Voltage (V)');

clear('t');

t{1} = data(2,1) * ( find(data(1:end-1,2)<=-.02&data(2:end,2)>-.02) );
t{2} = data(2,1) * ( find(data(1:end-1,3)<=-.02&data(2:end,3)>-.02) );
t{3} = data(2,1) * ( find(data(1:end-1,4)<=-.02&data(2:end,4)>-.02) );

subplot(2,2,4); plot(t{1}(2:end),1./diff(t{1}),'b');
title('Spike rate');
xlabel('Time (s)'); ylabel('Rate (Hz)');

