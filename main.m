function main(modo)
% OH - Sentinel-2 Telde. Reproduce the joint experimental analysis.
% main             : evaluation, comparison and K-means
% main('completo') : also rerun parameter sensitivity (150 runs)
% main('verificar'): check inputs only
if nargin==0, modo='analisis'; end
modo=validatestring(modo,{'analisis','completo','verificar'});
root=fileparts(mfilename('fullpath'));
old=pwd; cleanup=onCleanup(@() cd(old)); %#ok<NASGU>
cd(root); addpath(genpath(fullfile(root,'src')));
r=fullfile(root,'results');
required={'robustez_sa.mat','robustez_pso.mat','robustez_de.mat'};
for i=1:numel(required)
 assert(isfile(fullfile(r,required{i})),'Falta results/%s',required{i});
end
for b={'B02','B03','B04','B08','B11'}
 d=dir(fullfile(root,'data','raw',['*_' b{1} '_(Raw).tiff']));
 assert(numel(d)==1,'Falta banda o hay duplicados: %s',b{1});
end
scripts={'evaluacion_global','comparacion_algoritmos','baseline_kmeans','sensibilidad_algoritmos'};
for i=1:numel(scripts)
 assert(isfile(fullfile(root,'src',[scripts{i} '.m'])),'Falta src/%s.m',scripts{i});
end
fprintf('Entradas y rutas verificadas.\n');
if strcmp(modo,'verificar'), return; end
for i=1:3
 fprintf('\n=== %s ===\n',scripts{i});
 ejecutar(fullfile(root,'src',[scripts{i} '.m']));
end
if strcmp(modo,'completo')
 ejecutar(fullfile(root,'src','sensibilidad_algoritmos.m'));
end
fprintf('\nAnalisis finalizado. Resultados en %s\n',r);
end
function ejecutar(archivo)
% Separate workspace: legacy scripts use clear/clc/close all.
run(archivo);
end
