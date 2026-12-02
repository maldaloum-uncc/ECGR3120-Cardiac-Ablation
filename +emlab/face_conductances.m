function [g_r, g_z] = face_conductances(sigma, grid, mode)
%FACE_CONDUCTANCES Radial and axial conductances (S) on cylindrical ring faces.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 3 || isempty(mode)
    mode = 'harmonic';
end
switch lower(mode)
    case 'harmonic'
        face_mean = @emlab.harmonic_mean;
    case 'arithmetic'
        face_mean = @(a,b) (a + b) / 2;
    otherwise
        error('emlab:FaceMean', 'Face mean must be harmonic or arithmetic.');
end
r_face = (grid.R(1:end-1,:) + grid.R(2:end,:)) / 2;
g_r = face_mean(sigma(1:end-1,:), sigma(2:end,:)) .* (2 * pi * r_face);
g_z = face_mean(sigma(:,1:end-1), sigma(:,2:end)) .* (2 * pi * grid.R(:,1:end-1));
end
