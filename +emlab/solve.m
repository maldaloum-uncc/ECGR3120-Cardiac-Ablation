function out = solve(settings, mode)
%SOLVE Run the axisymmetric tissue simulation and compute its reported metrics.
% The kit masks metal after assigning each face's watts half to each cell.
% Thus reported power excludes the half of boundary-face power assigned to
% the electrode; summing face_powers directly gives total network power.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 1 || isempty(settings)
    settings = emlab.AblationSettings();
end
if nargin < 2
    mode = 'harmonic';
end
grid = emlab.build_grid(settings);
sigma = emlab.conductivity_map(grid, settings);
v = emlab.solve_potential(grid, sigma, settings, mode);
density = emlab.power_density(v, sigma, grid, settings, mode);
watts = density .* grid.volume;
tissue = grid.Z < 0;
power = sum(watts(:));
if settings.voltage == 0 || power == 0
    current = 0;
    resistance = Inf;
else
    current = power / settings.voltage;
    resistance = settings.voltage / current;
end
hot = tissue & density > settings.lesion_threshold & ~emlab.electrode_mask(grid,settings);
out = struct('grid', grid, 'sigma', sigma, 'v', v, ...
    'impedance', resistance, 'current', current, 'power', power, ...
    'fraction_myocardium', sum(watts(tissue))/power, ...
    'lesion_volume', sum(grid.volume(hot)));
end
