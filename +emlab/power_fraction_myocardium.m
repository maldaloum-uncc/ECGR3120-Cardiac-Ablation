function fraction = power_fraction_myocardium(v, sigma, grid, mode)
%POWER_FRACTION_MYOCARDIUM Fraction of nonmetal cell power below z=0.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 4
    mode = 'harmonic';
end
density = emlab.power_density(v, sigma, grid, [], mode);
watts = density .* grid.volume;
fraction = sum(watts(grid.Z < 0)) / sum(watts(:));
end
