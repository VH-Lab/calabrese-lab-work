
if i==1,
ra = ra_neurite2;
rm = 1./(sum(data(:,3:10)')+1/rm_neurite2);
l_neurite2 = 1./sqrt(abs(rm)/ra);
end;

if i==2,
ra = ra_soma;
rm = 1./(sum(data(:,3:5)')+1/rm_soma);
l_soma = 1./sqrt(abs(rm)/ra);
end;

if i==3,
ra = ra_axon2;
rm = 1./(sum(data(:,3:6)')+1/rm_axon2);
l_axon2 = 1./sqrt(abs(rm)/ra);
end;
