
figure(2)
load real_spikes2

shft = 0.008;

subplot(2,2,1)
hold off
plot(rs_z0,'r');
sp_z0 = grab_spike([data(:,1) data(:,2) ], 18, .2)+shft;
hold on
plot(sp_z0,'g');
title('Spontaneous spike');
zoom on


subplot(2,2,3)
hold off
plot(rs_n5,'r');
sp_n5 = grab_spike([data(:,1) data(:,2) ], 25, .2)+shft;
hold on
plot(sp_n5,'g');
title('Spike with -0.5nA injected');
zoom on


subplot(2,2,2)
hold off
plot(rs_z0,'r');
sp_z0 = grab_spike([data(:,1) data(:,2) ], 42, .2)+shft;
hold on
plot(sp_z0,'g');
title('Spike with 0.5nA injected');
zoom on

subplot(2,2,4)
checkrate
title('Firing rate vs. time');
zoom on
