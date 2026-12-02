function sigma = conductivity_map(grid, settings)
%CONDUCTIVITY_MAP Tissue lies below z=0 and blood fills the upper half-space.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 2 || isempty(settings)
    settings = emlab.AblationSettings();
end
sigma = settings.sigma_blood * ones(size(grid.Z));
sigma(grid.Z < 0) = settings.sigma_myocardium;
end
