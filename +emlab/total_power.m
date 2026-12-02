function power = total_power(v, sigma, grid, region, mode)
%TOTAL_POWER Integrated cell power outside the electrode (W).
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 5
    mode = 'harmonic';
end
density = emlab.power_density(v, sigma, grid, [], mode);
watts = density .* grid.volume;
if nargin >= 4 && ~isempty(region)
    watts = watts(region);
end
power = sum(watts(:));
end
