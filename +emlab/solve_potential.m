function v = solve_potential(grid, sigma, settings, mode)
%SOLVE_POTENTIAL Fix the metal and the outer shell, then solve for V (volts).
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 3 || isempty(settings)
    settings = emlab.AblationSettings();
end
if nargin < 4
    mode = 'harmonic';
end
electrode = emlab.electrode_mask(grid, settings);
fixed = electrode | emlab.far_boundary_mask(grid, settings);
[g_r, g_z] = emlab.face_conductances(sigma, grid, mode);
v = emlab.assemble_and_solve(grid, g_r, g_z, fixed, settings.voltage * double(electrode));
end
