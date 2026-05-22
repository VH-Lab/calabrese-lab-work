
%data = load('soma.dat');

clear('t');
 % get spike times
t{1} = data(2,1) * ( find(data(1:end-1,2)<=-.035&data(2:end,2)>-.035) );

fr = [t{1}(2:end) 1./diff(t{1}) ];  % firing rate

plot(fr(:,1),fr(:,2),[color]);
hold on;
plot(fr(:,1),fr(:,2),[color '.']);
%plot(data(2,1)*110001,7,'go');
%plot(data(2,1)*147501,8.5,'go');
%plot(data(2,1)*185001,11,'go');
a = axis;
plot([a(1) a(2)],[9 9],'g');
plot([a(1) a(2)],[6 6],'g');
plot([a(1) a(2)],[4 4],'g');
plot([a(1) a(2)],[1.7 1.7],'g');

