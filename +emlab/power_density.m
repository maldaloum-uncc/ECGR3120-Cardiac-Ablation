function density = power_density(v, sigma, grid, settings, mode)
%POWER_DENSITY Split each face's watts equally, then mask metal (W/m^3).
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 5
    mode = 'harmonic';
end
[p_r, p_z] = emlab.face_powers(v, sigma, grid, mode);
watts = zeros(size(v));
watts(1:end-1,:) = watts(1:end-1,:) + p_r/2;
watts(2:end,:) = watts(2:end,:) + p_r/2;
watts(:,1:end-1) = watts(:,1:end-1) + p_z/2;
watts(:,2:end) = watts(:,2:end) + p_z/2;
density = watts ./ grid.volume;
if nargin < 4 || isempty(settings)
    % The electrode is the equipotential at the largest magnitude.
    metal = abs(v) == max(abs(v(:)));
else
    metal = emlab.electrode_mask(grid, settings);
end
density(metal) = 0;
end
