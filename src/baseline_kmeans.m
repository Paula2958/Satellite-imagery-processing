%% OH - Baseline K-means
clear; clc; close all;
root = fileparts(fileparts(mfilename('fullpath')));
r = fullfile(root,'results');
f = fullfile(r,'figures','comparacion');
if ~isfolder(f), mkdir(f); end
nombres = {'SA';'PSO';'DE'};
archivos = {'robustez_sa.mat','robustez_pso.mat','robustez_de.mat'};
S = cell(3,1);
for a=1:3
    p=fullfile(r,archivos{a});
    if ~isfile(p), p=fullfile(r,'metrics',archivos{a}); end
    assert(isfile(p),'Falta %s',archivos{a});
    S{a}=load(p);
end
%% Reconstruir los mismos datos sin modificar la mascara original
bandas={'B02','B03','B04','B08','B11'};
B=cell(1,5);
for j=1:5
    d=dir(fullfile(root,'data','raw',['*_' bandas{j} '_(Raw).tiff']));
    assert(numel(d)==1,'Falta una banda o hay duplicados: %s',bandas{j});
    B{j}=double(imread(fullfile(d.folder,d.name)));
    assert(isequal(size(B{j}),size(B{1})),'Dimensiones incompatibles');
end
mask=true(size(B{1}));
for j=1:5, mask=mask & isfinite(B{j}) & B{j}>0; end
b=B{2}; red=B{3}; nir=B{4}; swir=B{5};
X0=[(nir(mask)-red(mask))./(nir(mask)+red(mask)), ...
    (b(mask)-nir(mask))./(b(mask)+nir(mask)), ...
    (swir(mask)-nir(mask))./(swir(mask)+nir(mask))];
pos=find(mask); ok=all(isfinite(X0),2); pos=pos(ok); X0=X0(ok,:);
mu=mean(X0,1); sd=std(X0,0,1); sd(sd==0)=1;
X=(X0-mu)./sd; K=4;
idx=S{1}.idx(:);
for a=1:3
    assert(isequal(idx,S{a}.idx(:)),'Las muestras no coinciden: %s',nombres{a});
    delta=abs(X(idx,:)-S{a}.Xm);
    assert(max(delta(:))<1e-8,'Datos normalizados incompatibles: %s',nombres{a});
end
fuera=setdiff((1:size(X,1))',idx);
assert(~isempty(fuera),'No hay pixeles fuera de la muestra');
rng(2026); q=fuera(randperm(numel(fuera),min(3000,numel(fuera))));
%% K-means: diez semillas, misma muestra y normalizacion
costes=zeros(10,1); tiempos=costes; centros=cell(10,1);
for e=1:10
    rng(e); tic;
    [~,c]=kmeans(X(idx,:),K,'Start','plus','Replicates',1,'MaxIter',300,'EmptyAction','singleton');
    tiempos(e)=toc; centros{e}=c;
    D=zeros(numel(idx),K);
    for k=1:K, D(:,k)=sum((X(idx,:)-c(k,:)).^2,2); end
    [d,L]=min(D,[],2); costes(e)=mean(d)+2*(K-numel(unique(L)));
end
[~,best]=min(costes); C=centros(best); nombres={'K-means'};
R=table((1:10)',costes,tiempos,'VariableNames',{'Semilla','Coste','Tiempo'});
writetable(R,fullfile(r,'robustez_kmeans.csv'));
coste=zeros(1,1); costeFuera=coste; costeMuestra=coste; db=coste; sil=coste; sep=coste; vacios=coste;
mapas=cell(1,1); tablas=cell(1,1);
% Distancias entre los mismos pixeles de evaluacion para Silhouette.
Y=X(q,:); A=zeros(numel(q));
for j=1:size(Y,2), A=A+(Y(:,j)-Y(:,j)').^2; end
A=sqrt(A);
for a=1
    c=C{a}; assert(isequal(size(c),[K 3]),'Centroides incompatibles');
    D=zeros(size(X,1),K);
    for k=1:K, D(:,k)=sum((X-c(k,:)).^2,2); end
    [d,L]=min(D,[],2);
    coste(a)=mean(d); costeFuera(a)=mean(d(fuera));
    costeMuestra(a)=mean(d(idx))+2*(K-numel(unique(L(idx))));
    n=accumarray(L,1,[K 1]); vacios(a)=nnz(n==0);
    M=zeros(K,3); scatter=zeros(K,1);
    for k=1:K
        z=X(L==k,:);
        if ~isempty(z), M(k,:)=mean(z,1); scatter(k)=mean(sqrt(sum((z-M(k,:)).^2,2))); end
    end
    P=zeros(K); R=zeros(K);
    for i=1:K
        for j=1:K
            if i~=j
                P(i,j)=norm(M(i,:)-M(j,:));
                R(i,j)=(scatter(i)+scatter(j))/max(P(i,j),eps);
            end
        end
    end
    P(1:K+1:end)=inf;
    if vacios(a)==0, db(a)=mean(max(R,[],2)); sep(a)=min(P(:)); else, db(a)=NaN; sep(a)=NaN; end
    l=L(q); sv=zeros(numel(q),1);
    if numel(unique(l))<2
        sil(a)=NaN;
    else
        for i=1:numel(q)
            own=find(l==l(i)); own(own==i)=[];
            if isempty(own), continue; end
            ai=mean(A(i,own)); bi=inf;
            for k=1:K
                other=l==k;
                if k~=l(i) && any(other), bi=min(bi,mean(A(i,other))); end
            end
            sv(i)=(bi-ai)/max([ai,bi,eps]);
        end
        sil(a)=mean(sv);
    end
    mapa=zeros(size(mask)); mapa(pos)=L; mapas{a}=mapa;
    original=c.*sd+mu;
    tablas{a}=table((1:K)',n,100*n/sum(n),original(:,1),original(:,2),original(:,3), ...
        'VariableNames',{'Clase','Pixeles','Porcentaje','NDVI','NDWI','NDBI'});
    writetable(tablas{a},fullfile(r,['evaluacion_' lower(nombres{a}) '_clases.csv']));
end
T=table(string(nombres),costeMuestra,coste,costeFuera,sil,db,sep,vacios, ...
    'VariableNames',{'Algoritmo','CosteMuestraPenalizado','CosteTotal','CosteFueraMuestra','Silhouette','DaviesBouldin','SeparacionMinima','GruposVacios'});
disp(T); writetable(T,fullfile(r,'evaluacion_kmeans.csv'));
save(fullfile(r,'evaluacion_kmeans.mat'),'T','mapas','C','tablas','idx','q','mu','sd','R','centros','best');
fig=figure('Name','Evaluacion global'); tiledlayout(2,2);
metricas={coste,costeFuera,sil,db}; titulos={'Coste total','Coste fuera de muestra','Silhouette','Davies-Bouldin'};
for j=1:4, nexttile; bar(metricas{j}); xticks(1); xticklabels(nombres); title(titulos{j}); grid on; end
exportgraphics(fig,fullfile(f,'evaluacion_kmeans.png'),'Resolution',200);
fprintf('\nEvaluacion guardada en results. Silhouette sobre %d pixeles comunes fuera de muestra.\n',numel(q));
