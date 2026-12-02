function mask = electrode_mask(grid, settings)
%ELECTRODE_MASK Identify cell centres inside the metallic sphere.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 2 || isempty(settings)
    settings = emlab.AblationSettings();
end
centre_z = settings.electrode_radius - settings.depth;
mask = hypot(grid.R, grid.Z - centre_z) <= settings.electrode_radius;
end
