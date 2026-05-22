
figure(2)
load /home/vanhoosr/HN/HN-actual/spikes_HN3

shft = 0.00;

subplot(2,2,1)
hold off
plot(sp_p022,'r');
sp = grab_spike([data(:,1) data(:,2) ], 8, .4)+shft;
hold on
plot(sp,'g');
title('Spike with 0.22nA injected');
zoom on


subplot(2,2,3)
hold off
plot(sp_n03,'r');
sp = grab_spike([data(:,1) data(:,2) ], 16, .4)+shft;
hold on
plot(sp,'g');
title('Spike with -0.03nA injected');
zoom on


subplot(2,2,2)
hold off
plot(sp_n08,'r');
sp_z0 = grab_spike([data(:,1) data(:,2) ], 24, .4)+shft;
hold on
plot(sp_z0,'g');
title('Spike with -0.08nA injected');
zoom on

subplot(2,2,4)
checkrate
title('Firing rate vs. time');
zoom on
