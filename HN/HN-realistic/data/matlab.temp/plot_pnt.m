subplot(2,2,1);

hold off
plot([peak{13}(i) peak{14}(i) peak{15}(i)],'o')
hold on
plot([peak{13}(i) peak{14}(i) peak{15}(i)])    
plot([peak{16}(i) peak{17}(i) peak{18}(i)],'ro')
plot([peak{16}(i) peak{17}(i) peak{18}(i)],'r') 
plot([peak{19}(i) peak{20}(i) peak{21}(i)],'ko')
plot([peak{19}(i) peak{20}(i) peak{21}(i)],'k') 

subplot(2,2,2);

hold off
plot([trough{13}(i) trough{14}(i) trough{15}(i)],'o')
hold on 
plot([trough{13}(i) trough{14}(i) trough{15}(i)])       
plot([trough{16}(i) trough{17}(i) trough{18}(i)],'ro')
plot([trough{16}(i) trough{17}(i) trough{18}(i)],'r') 
plot([trough{19}(i) trough{20}(i) trough{21}(i)],'ko')
plot([trough{19}(i) trough{20}(i) trough{21}(i)],'k') 

subplot(2,2,3);

hold off
plot([peak{13}(i) peak{16}(i) peak{19}(i)],'o')
hold on 
plot([peak{13}(i) peak{16}(i) peak{19}(i)])       
plot([peak{14}(i) peak{17}(i) peak{20}(i)],'ro')
plot([peak{14}(i) peak{17}(i) peak{20}(i)],'r') 
plot([peak{15}(i) peak{18}(i) peak{21}(i)],'ko')
plot([peak{15}(i) peak{18}(i) peak{21}(i)],'k') 

subplot(2,2,4);

hold off
plot([trough{13}(i) trough{16}(i) trough{19}(i)],'o')
hold on 
plot([trough{13}(i) trough{16}(i) trough{19}(i)])
plot([trough{14}(i) trough{17}(i) trough{20}(i)],'ro')
plot([trough{14}(i) trough{17}(i) trough{20}(i)],'r')
plot([trough{15}(i) trough{18}(i) trough{21}(i)],'ko')
plot([trough{15}(i) trough{18}(i) trough{21}(i)],'k')

