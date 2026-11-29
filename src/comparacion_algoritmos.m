%% OH - Comparacion experimental de las mejores soluciones y robustez
clear; clc; close all;
root=fileparts(fileparts(mfilename('fullpath')));
r=fullfile(root,'results'); f=fullfile(r,'figures','comparacion');
if ~isfolder(f), mkdir(f); end
nombres=["SA";"PSO";"DE"];
archivos={'robustez_sa.mat','robustez_pso.mat','robustez_de.mat'};
G=load(fullfile(r,'evaluacion_global.mat'));
S=cell(3,1); costes=cell(3,1); tiempos=cell(3,1); semillas=cell(3,1);
H=cell(3,1); E=cell(3,1);
for a=1:3
 S{a}=load(fullfile(r,archivos{a}));
 costes{a}=S{a}.costes(:); tiempos{a}=S{a}.tiempos(:); semillas{a}=S{a}.semillas(:);
 assert(numel(costes{a})==10 && numel(tiempos{a})==10,'Se esperaban diez ejecuciones');
end
H{1}=S{1}.mejorHistorial(:); H{2}=S{2}.mejorHistorial(:);
H{3}=S{3}.historiales{S{3}.mejorEjecucion}(:);
E{1}=1+(1:numel(H{1}))';
E{2}=S{2}.parametros.nParticulas*(1+(1:numel(H{2}))');
E{3}=S{3}.parametros.NP*(1+(1:numel(H{3}))');
T=G.T; assert(isequal(string(T.Algoritmo),nombres),'Orden inesperado');
T.MejorCoste=cellfun(@min,costes); T.CosteMedio=cellfun(@mean,costes);
T.DesviacionCoste=cellfun(@std,costes); T.PeorCoste=cellfun(@max,costes);
T.TiempoMedio=cellfun(@mean,tiempos); T.DesviacionTiempo=cellfun(@std,tiempos);
T.Evaluaciones=cellfun(@(x)x(end),E);
T.MejorSemilla=zeros(3,1);
for a=1:3
 [~,i]=min(costes{a}); T.MejorSemilla(a)=semillas{a}(i);
 assert(abs(T.MejorCoste(a)-H{a}(end))<1e-8,'Historial incompatible');
 assert(abs(T.MejorCoste(a)-T.CosteMuestraPenalizado(a))<1e-8,'Evaluacion global incompatible');
end
writetable(T,fullfile(r,'comparacion_algoritmos.csv')); disp(T);
% Costes y tiempos (tiempos registrados, no benchmark controlado)
fig=figure; tiledlayout(1,2); nexttile;
bar([T.MejorCoste T.CosteMedio]); xticklabels(nombres); legend('Mejor','Media'); ylabel('Coste'); grid on;
nexttile; bar(T.TiempoMedio); hold on; errorbar(1:3,T.TiempoMedio,T.DesviacionTiempo,'.k'); xticklabels(nombres); ylabel('Tiempo (s)'); grid on;
exportgraphics(fig,fullfile(f,'comparacion_costes_tiempos.png'),'Resolution',200);
fig=figure; hold on;
for a=1:3, boxchart(a*ones(10,1),costes{a}); end
xticks(1:3); xticklabels(nombres); ylabel('Coste penalizado'); title('Robustez: diez semillas'); grid on;
exportgraphics(fig,fullfile(f,'comparacion_boxplot.png'),'Resolution',200);
fig=figure; hold on;
for a=1:3, stairs(E{a},H{a},'LineWidth',1.5); end
legend(nombres,'Location','best'); xlabel('Evaluaciones de la funcion objetivo'); ylabel('Mejor coste acumulado'); grid on;
title('Convergencia de las mejores ejecuciones');
exportgraphics(fig,fullfile(f,'comparacion_convergencia.png'),'Resolution',200);
% Alinear etiquetas por distancia de centroides normalizados respecto a SA.
K=size(G.C{1},1); P=perms(1:K); mapas=G.mapas; centros=G.C; alineacion=zeros(3,K);
for a=1:3
 scores=zeros(size(P,1),1);
 for j=1:size(P,1), d=G.C{1}-G.C{a}(P(j,:),:); scores(j)=sum(d(:).^2); end
 [~,j]=min(scores); p=P(j,:); alineacion(a,:)=p;
 centros{a}=G.C{a}(p,:); m=G.mapas{a};
 for k=1:K, mapas{a}(m==p(k))=k; end
end
fig=figure; tiledlayout(1,3); colores=[0.85 0.85 0.85; lines(K)];
for a=1:3, nexttile; imagesc(mapas{a},[0 K]); axis image off; title(nombres(a)); end
colormap(fig,colores); cb=colorbar; cb.Ticks=0:K; cb.TickLabels=["Sin datos",string(1:K)];
exportgraphics(fig,fullfile(f,'comparacion_mapas.png'),'Resolution',200);
fig=figure; tiledlayout(1,3);
for j=1:3
 nexttile; V=zeros(K,3);
 for a=1:3, c=centros{a}.*G.sd+G.mu; V(:,a)=c(:,j); end
 bar(V); xlabel('Clase alineada'); grid on; tit={'NDVI','NDWI','NDBI'}; title(tit{j});
end
legend(nombres,'Location','best');
exportgraphics(fig,fullfile(f,'comparacion_centroides.png'),'Resolution',200);
save(fullfile(r,'comparacion_algoritmos.mat'),'T','E','H','costes','tiempos','alineacion');
fprintf('\nComparacion guardada. Los tiempos originales no constituyen un benchmark controlado.\n');
