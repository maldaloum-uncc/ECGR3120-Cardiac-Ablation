function mask = far_boundary_mask(grid, settings)
%FAR_BOUNDARY_MASK Ground the spherical outer shell.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 2 || isempty(settings)
    settings = emlab.AblationSettings();
end
mask = hypot(grid.R, grid.Z) >= settings.domain_radius;
end
