load resPiMC_DIST.txt;
nsamples = 10;
nexp = size(resPiMC_DIST,1);

resPiMCMoy = zeros(nexp/nsamples,5);
for i = 1:nexp/nsamples
      kstart = (i-1)*nsamples+1;
   for j = 1:nsamples
      k = (i-1)*nsamples+j;
      
      resPiMCMoy(i,2) = resPiMC_DIST(k,2);
      resPiMCMoy(i,3) = resPiMC_DIST(k,3);
      resPiMCMoy(i,4) = resPiMC_DIST(k,4);

      resPiMCMoy(i,1) = resPiMCMoy(i,1) + resPiMC_DIST(k,1);
      resPiMCMoy(i,5) = resPiMCMoy(i,5) + resPiMC_DIST(k,5);
   end
   resPiMCMoy(i,1) = resPiMCMoy(i,1)/(nsamples-1);
resPiMCMoy(i,5) = median(resPiMC_DIST(kstart:kstart+(nsamples-1),5));
   %resPiMCMoy(i,5) = resPiMCMoy(i,5)/(nsamples-1);
end

%% STRONG SCALING FIGURE
% SHARED (1Worker - P Thread)
resSHARED = resPiMCMoy(find(resPiMCMoy(:,3)==1),:);

% DIST (1-8 Worker - 1 Thread)
resDIST = resPiMCMoy(find(resPiMCMoy(:,4)==1),:);
[is,js] = sort(resDIST(:,3));

% DIST-SHARED (2Th/Worker, 4 Th/Worker)
resDIST2 = resPiMCMoy(find(resPiMCMoy(:,4)==2),:);
[is2,js2] = sort(resDIST2(:,3));

resDIST4 = resPiMCMoy(find(resPiMCMoy(:,4)==4),:);
[is4,js4] = sort(resDIST4(:,3));


scLin = max(resSHARED(:,5))./[1 2 4 8];

figure; hold on; grid on;
set(gca(),"fontsize",20);title("Shared VS Dist. - Strong scaling");
plot(resSHARED(:,4),scLin,'-r+',"linewidth",3);
plot(resSHARED(:,4),resSHARED(:,5),'-k+',"linewidth",3);
plot(resDIST(js,3).*resDIST(js,4),resDIST(js,5),'-o',"linewidth",3);
ylabel("Time (ms)");
xlabel("Number of processes");
h = legend('linear 64e6', 'SHARED 1 W / P Th','DIST P W / 1 Th');
legend(h,"location","northeast");
hold off;

figure; hold on; grid on;
set(gca(),"fontsize",20);title("2LVL MC for PI : Strong scaling");
plot(resDIST(js,3).*resDIST(js,4),resDIST(js,5),'-o',"linewidth",3);
plot(resDIST2(js2,3).*resDIST2(js2,4),resDIST2(js2,5),'-og',"linewidth",3);
plot(resDIST4(js4,3).*resDIST4(js4,4),resDIST4(js4,5),'-or',"linewidth",3);
ylabel("Time (ms)");
xlabel("Number of processes");
h = legend('DIST P W / 1 Th', 'DIST2 P W / 2 Th','DIST4 P W / 4 Th' );
legend(h,"location","northeast");
hold off;
