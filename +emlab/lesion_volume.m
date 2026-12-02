function volume = lesion_volume(v, sigma, grid, settings, mode)
%LESION_VOLUME Myocardium above the electrical power-density threshold (m^3).
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 4 || isempty(settings)
    settings = emlab.AblationSettings();
end
if nargin < 5
    mode = 'harmonic';
end
density = emlab.power_density(v, sigma, grid, settings, mode);
hot = grid.Z < 0 & density > settings.lesion_threshold & ...
    ~emlab.electrode_mask(grid, settings);
volume = sum(grid.volume(hot));
end
