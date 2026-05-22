
data = load('soma.dat');

clear('t');
 % get spike times
t{1} = data(2,1) * ( find(data(1:end-1,2)<=-.02&data(2:end,2)>-.02) );

if (size(t{1})<100),
   error = 1000;
else,
   fr = [t{1}(2:end) 1./diff(t{1}) ];  % firing rate

   fr_sampled = [ data(:,1) interp1(fr(:,1),fr(:,2),data(:,1),'nearest')];

   pt1 = fr_sampled(110001,2);
   pt2 = fr_sampled(147501,2);
   pt3 = fr_sampled(185001,2);

   error = norm([pt1-7 pt2-8.5 pt3-11]);
end;

save genesis_matchfunction error -ASCII -DOUBLE

