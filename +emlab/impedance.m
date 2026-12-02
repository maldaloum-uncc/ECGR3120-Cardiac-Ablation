function value = impedance(v, sigma, grid, settings, mode)
%IMPEDANCE Electrode impedance in ohms, using the kit's cell-power convention.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 4 || isempty(settings)
    settings = emlab.AblationSettings();
end
if nargin < 5
    mode = 'harmonic';
end
current = emlab.electrode_current(v, sigma, grid, settings, mode);
if current == 0
    value = Inf;
else
    value = settings.voltage / current;
end
end
