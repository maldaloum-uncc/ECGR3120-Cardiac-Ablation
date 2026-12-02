function current = electrode_current(v, sigma, grid, settings, mode)
%ELECTRODE_CURRENT Current from integrated nonmetal power divided by voltage.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 4 || isempty(settings)
    settings = emlab.AblationSettings();
end
if nargin < 5
    mode = 'harmonic';
end
if settings.voltage == 0
    current = 0;
else
    current = emlab.total_power(v, sigma, grid, [], mode) / settings.voltage;
end
end
