for i = 13 : 21,
   eval([' data = load('' full' int2str(i) '-soma.dat'');']);
   sp_soma{i} = grab_spike(data,45,0.250);
   eval([' data = load('' full' int2str(i) '-neurite.dat'');']);
   sp_neurite{i} = grab_spike(data,45.0,0.250);
   eval([' data = load('' full' int2str(i) '-axon.dat'');']);
   sp_axon{i} = grab_spike(data,45.0,0.250);
end;
