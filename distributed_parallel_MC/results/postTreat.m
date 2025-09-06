load resPiMC.txt;
nsamples = 20;
nexp = size(resPiMC,1);

resPiMCMoy = zeros(nexp/nsamples,4);
for i = 1:nexp/nsamples
   for j = 1:nsamples
      k = (i-1)*nsamples+j;
      
      resPiMCMoy(i,2) = resPiMC(k,2);
      resPiMCMoy(i,3) = resPiMC(k,3);

      resPiMCMoy(i,1) = resPiMCMoy(i,1) + resPiMC(k,1);
      resPiMCMoy(i,4) = resPiMCMoy(i,4) + resPiMC(k,4);
   end
   resPiMCMoy(i,1) = resPiMCMoy(i,1)/nsamples;
   resPiMCMoy(i,4) = resPiMCMoy(i,4)/nsamples;
end

% STRONG SCALING FIGURE

II = find(resPiMCMoy(:,2)==16e6);
[ii,jj]=sort(resPiMCMoy(II,3));
strongScale_16e6 = resPiMCMoy(II,:);
strongScale_16e6(jj,:);
scLin = max(strongScale_16e6(:,4))./[strongScale_16e6(jj,3)];

II5 = find(resPiMCMoy(:,2)==16e5);
[ii5,jj5]=sort(resPiMCMoy(II5,3));
strongScale_16e5 = resPiMCMoy(II5,:);
strongScale_16e5(jj5,:);
scLin5 = max(strongScale_16e5(:,4))./[strongScale_16e5(jj5,3)];

figure; hold on; grid on;
set(gca(),"fontsize",20);title("MC for PI : Strong scaling");
plot(strongScale_16e6(jj,3),scLin,'-r+',"linewidth",3);
plot(strongScale_16e6(jj,3),strongScale_16e6(jj,4),'-o',"linewidth",3);
plot(strongScale_16e5(jj5,3),scLin5,'-k+',"linewidth",3);
plot(strongScale_16e5(jj5,3),strongScale_16e5(jj5,4),'-og',"linewidth",3);
ylabel("Time (ms)");
xlabel("Number of threads");
h = legend('linear 16e6', 'M/S 16e6','linear 16e5', 'M/S 16e5' );
legend(h,"location","northeast");
hold off;

% WEAK SCALING FIGURE

%NLOC = 1e6
weakScale_16e6 = resPiMCMoy(find(resPiMCMoy(:,2)./resPiMCMoy(:,3)==16e6),:);
weakScale_1e6 = resPiMCMoy(find(resPiMCMoy(:,2)./resPiMCMoy(:,3)==1e6),:);
weakScale_1e5 = resPiMCMoy(find(resPiMCMoy(:,2)./resPiMCMoy(:,3)==1e5),:);
weakScale_1e4 = resPiMCMoy(find(resPiMCMoy(:,2)./resPiMCMoy(:,3)==1e4),:);

figure; hold on; grid on;
set(gca(),"fontsize",20);title("MC for PI : Weak scaling");
plot(weakScale_16e6(:,3),weakScale_16e6(:,4),'-ok',"linewidth",3);
plot(weakScale_1e6(:,3),weakScale_1e6(:,4),'-o',"linewidth",3);
plot(weakScale_1e5(:,3),weakScale_1e5(:,4),'-or',"linewidth",3);
plot(weakScale_1e4(:,3),weakScale_1e4(:,4),'-og',"linewidth",3);
ylabel("Time (ms)");
xlabel("Number of threads");
h = legend('M/S loc 16e6', 'M/S loc 1e6','M/S loc 1e5', 'M/S loc 1e4' );
legend(h,"location","northeast");
hold off;

figure; hold on; grid on;
set(gca(),"fontsize",20);title("MC for PI : Weak scaling");
plot(weakScale_1e6(:,3),weakScale_1e6(:,4),'-o',"linewidth",3);
plot(weakScale_1e5(:,3),weakScale_1e5(:,4),'-or',"linewidth",3);
plot(weakScale_1e4(:,3),weakScale_1e4(:,4),'-og',"linewidth",3);
ylabel("Time (ms)");
xlabel("Number of threads");
h = legend('M/S loc 1e6','M/S loc 1e5', 'M/S loc 1e4' );
legend(h,"location","northeast");
hold off;

# ERROR(Totalcount*numWorkers) 
[is,js] = sort(resPiMCMoy(:,2));

figure; hold on; grid on;
set(gca(),"fontsize",20);title("MC for PI : Error(Totalcount*numWorkers)");
plot(resPiMCMoy(js,2),log10(resPiMCMoy(js,1)),'o');
ylabel("log10(error)");
xlabel("TotalCount * numWorkers");
legend(h,"location","northeast");
hold off;
