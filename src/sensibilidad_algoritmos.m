%% Sensibilidad OFAT con presupuesto comun
clear; clc; close all;
root=fileparts(fileparts(mfilename('fullpath')));
addpath(genpath(fullfile(root,'src')));
out=fullfile(root,'results'); figs=fullfile(out,'figures','sensibilidad');
if ~exist(figs,'dir'), mkdir(figs); end
S=load(fullfile(out,'robustez_sa.mat'),'Xm','K','penalizacion');
X=S.Xm; K=S.K; pen=S.penalizacion; B=6000;
% Una configuracion base y cuatro alternativas por algoritmo.
A=["SA";"SA";"SA";"SA";"SA";"PSO";"PSO";"PSO";"PSO";"PSO";"DE";"DE";"DE";"DE";"DE"];
P=repmat("Base",15,1); P([2 3])="alpha"; P([4 5])="paso"; P([7 8])="w"; P([9 10])="nParticulas"; P([12 13])="F"; P([14 15])="CR";
V=[NaN;.95;.99;.05;.30;NaN;.4;.9;20;50;NaN;.5;1;.3;.6];
R=cell(150,8); q=0;
for i=1:numel(A)
 for seed=1:10
  rng(seed,'twister'); t=tic;
  switch A(i)
   case "SA"
    alpha=.98; paso=.15;
    if P(i)=="alpha", alpha=V(i); elseif P(i)=="paso", paso=V(i); end
    [cost,C]=sa_budget(X,K,pen,alpha,paso,B);
   case "PSO"
    p=struct('K',K,'penalizacion',pen,'nParticulas',30,'w',.72,'c1',1.49,'c2',1.49);
    if P(i)~="Base", p.(char(P(i)))=V(i); end
    p.maxIter=B/p.nParticulas-1;
    evalc('r=pso_core(X,p);'); cost=r.mejorCosteGlobal; C=r.mejoresCentros;
   case "DE"
    p=struct('K',K,'penalizacion',pen,'NP',30,'F',.8,'CR',.9,'maxIter',B/30-1);
    if P(i)~="Base", p.(char(P(i)))=V(i); end
    evalc('r=de_core(X,p);'); cost=r.mejorCosteGlobal; C=r.mejoresCentros;
  end
  elapsed=toc(t); [~,empty]=objective(X,C,pen);
  q=q+1; R(q,:)={A(i),P(i),V(i),seed,cost,elapsed,B,empty};
 end
 fprintf('%s %s %.3g: terminado (%d/15)\n',A(i),P(i),V(i),i);
end
T=table(string(R(:,1)),string(R(:,2)),cell2mat(R(:,3)),cell2mat(R(:,4)),cell2mat(R(:,5)),cell2mat(R(:,6)),cell2mat(R(:,7)),cell2mat(R(:,8)),'VariableNames',{'Algoritmo','Parametro','Valor','Semilla','Coste','Tiempo','Evaluaciones','GruposVacios'});
M=zeros(15,5);
for i=1:15
 ix=(i-1)*10+(1:10); c=T.Coste(ix);
 M(i,:)=[min(c),mean(c),std(c),mean(T.Tiempo(ix)),sum(T.GruposVacios(ix)>0)];
end
Resumen=table(A,P,V,M(:,1),M(:,2),M(:,3),M(:,4),M(:,5),'VariableNames',{'Algoritmo','Parametro','Valor','MejorCoste','CosteMedio','Desviacion','TiempoMedio','EjecucionesConVacios'});
writetable(T,fullfile(out,'sensibilidad_algoritmos.csv'));
writetable(Resumen,fullfile(out,'sensibilidad_resumen.csv'));
save(fullfile(out,'sensibilidad_algoritmos.mat'),'T','Resumen','B');
for j=1:3
 ix=(j-1)*5+(1:5); f=figure('Name',char(A(ix(1))));
 labels=P(ix)+"="+string(V(ix)); labels(1)="Base";
 errorbar(1:5,M(ix,2),M(ix,3),'o','LineWidth',1.5); grid on;
 xticks(1:5); xticklabels(labels); xtickangle(25); ylabel('Coste medio +/- desviacion tipica'); title('Sensibilidad '+A(ix(1)));
 exportgraphics(f,fullfile(figs,'sensibilidad_'+A(ix(1))+'.png'),'Resolution',200);
end
disp(Resumen);
function [best,Cbest]=sa_budget(X,K,pen,alpha,paso,B)
 C=zeros(K,size(X,2)); C(1,:)=X(randi(size(X,1)),:);
 for k=2:K
  D=dist(X,C(1:k-1,:)); [~,i]=max(min(D,[],2)); C(k,:)=X(i,:);
 end
 current=objective(X,C,pen); best=current; Cbest=C;
 for e=2:B
  temp=max(.001,alpha^floor((e-2)/30));
  N=C; k=randi(K); N(k,:)=N(k,:)+paso*randn(1,size(X,2));
  c=objective(X,N,pen); delta=c-current;
  if delta<=0 || rand<exp(-delta/temp), C=N; current=c; end
  if current<best, best=current; Cbest=C; end
 end
end
function [c,empty]=objective(X,C,pen)
 [d,l]=min(dist(X,C),[],2); empty=size(C,1)-numel(unique(l)); c=mean(d)+pen*empty;
end
function D=dist(X,C)
 D=zeros(size(X,1),size(C,1));
 for k=1:size(C,1), D(:,k)=sum((X-C(k,:)).^2,2); end
end
