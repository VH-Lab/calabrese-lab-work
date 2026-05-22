function spike_image = grab_spike(data, t, window);

%  spike_image = GRAB_SPIKE(data, time, window);
%
%  GRAB_SPIKE returns the spike occuring nearest in time to t.  data is assumed
%  to have time in the first column, and membrane voltage in the second column.
%  The spikes are assumed to reach at least -0.020 V.  The points describing
%  spike time +/- window time units are grabbed.

s_r = 1/(data(2,1)-data(1,1)); % find the sampling rate used

  % first, find all spike times using a -0.020 V threshold
st = data(( find(data(1:end-1,2)<=-.02&data(2:end,2)>-.02) ),1);

[y,i] = min(abs(st-t));  % find the closest one to t

j = find(abs(data(:,1)-st(i))<.1/s_r);  % find the index in data when the spike occurs

p = ceil(window*s_r);  % find how big to make window

st2 = local_max(data(j-p:j+p,2)); % find the local maxes in the window

[m,k] = min(abs(st2-(p+1))); % find the closest one to the center of the image

j = j + (st2(k)-(p+1));

spike_image = data(j-p:j+p,2);

