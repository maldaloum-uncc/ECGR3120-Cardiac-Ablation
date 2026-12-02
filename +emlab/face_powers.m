function [p_r, p_z] = face_powers(v, sigma, grid, mode)
%FACE_POWERS Joule heating G*(delta V)^2 on radial and axial faces (W).
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 4
    mode = 'harmonic';
end
[g_r, g_z] = emlab.face_conductances(sigma, grid, mode);
p_r = g_r .* diff(v, 1, 1).^2;
p_z = g_z .* diff(v, 1, 2).^2;
end
