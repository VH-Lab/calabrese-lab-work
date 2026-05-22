

for i=13:21,

  peak{i} = [sp_soma{i}(floor(length(sp_soma{i})/2)+1) sp_axon{i}(floor(length(sp_axon{i})/2)+1) sp_neurite{i}(floor(length(sp_neurite{i})/2)+1);];
  trough{i} = [min(sp_soma{i}) min(sp_axon{i}) min(sp_neurite{i})];

end;
