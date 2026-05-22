function [Rin, Eleak] = slopes(time, voltage, current, t1, t2)

% function [Rin, Eleak] = slopes(current, voltage, t1, t2)
% returns Rin and Eleak as calculated by current/voltage traces
% only data from t1 to t2 are used

it1 = find(time==t1);
it2 = find(time==t2);

M_cur = (current(it2)-current(it1))/(t2-t1);
M_vol = (voltage(it2)-voltage(it1))/(t2-t1);

Rin = M_vol/M_cur;

Eleak = voltage(it2) - Rin * current(it2);
