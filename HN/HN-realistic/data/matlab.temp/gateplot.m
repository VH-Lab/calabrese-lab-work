
subplot(4,1,1);
plot(data(:,1),data(:,2)); zoom on;
title('Voltage'); ylabel(''); % xlabel('Time (s)');

input('hit return when zoomed okay');

a = axis; x = a(1:2);

subplot(4,1,2);
plot(gdata(:,1),gdata(:,2).*gdata(:,2).*gdata(:,2));
a = axis; axis([ x a(3:4)]);
%title('I_K1');
ylabel('X (A)');
%xlabel('Time (s)');

subplot(4,1,3);
plot(gdata(:,1),gdata(:,3));
a = axis; axis([ x a(3:4)]);
%title('I_A');
ylabel('Y (A)');
%xlabel('Time (s)');

subplot(4,1,4);
plot(gdata(:,1),gdata(:,3).*gdata(:,2).*gdata(:,2).*gdata(:,2));
a = axis; axis([ x a(3:4)]);
%title('I_K2');
ylabel('Z (A)');
%xlabel('Time (s)');

