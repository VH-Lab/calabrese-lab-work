
%data = load('soma.dat');

clear('t');
 % get spike times
t{1} = data(2,1) * ( find(data(1:end-1,2)<=-.030&data(2:end,2)>-.030) );

fr = [t{1}(2:end) 1./diff(t{1}) ];  % firing rate

plot(fr(:,1),fr(:,2),[color]);
hold on;
plot(fr(:,1),fr(:,2),[color '.']);
plot(data(2,1)*110001,7,'go');
plot(data(2,1)*147501,8.5,'go');
plot(data(2,1)*185001,11,'go');
a = axis;
plot([a(1) a(2)],[7 7],'g');
plot([a(1) a(2)],[8.5 8.5],'g');
plot([a(1) a(2)],[11 11],'g');

