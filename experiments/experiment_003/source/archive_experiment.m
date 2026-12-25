function dest = archive_experiment()
C = experiment_config();
assert(isfile(fullfile(C.results,'experiment_results.mat')),'No completed experiment');
base = fullfile(C.root,'experiments');
dest = fullfile(base,['run_' datestr(now,'yyyymmdd_HHMMSS')]);
assert(~exist(dest,'dir'),'Archive already exists');
mkdir(dest); mkdir(fullfile(dest,'source'));
copyfile(C.results,fullfile(dest,'results'));
copyfile(C.figures,fullfile(dest,'figures'));
copyfile(fullfile(C.root,'*.m'),fullfile(dest,'source'));
fprintf('Archived: %s\n',dest);
end
