function grid = build_grid(settings)
%BUILD_GRID Cell-centred axisymmetric grid; rows are radial, columns are axial.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 1 || isempty(settings)
    settings = emlab.AblationSettings();
end
h = settings.electrode_radius / settings.cells_per_tip_radius;
nr = round_even(settings.domain_radius / h);
nz = round_even(2 * settings.domain_half_height / h);
r = ((0:nr-1)' + 0.5) * h;
z = -settings.domain_half_height + ((0:nz-1) + 0.5) * h;
[R, Z] = ndgrid(r, z);
grid = struct('h', h, 'nr', nr, 'nz', nz, 'r', r, 'z', z, ...
    'R', R, 'Z', Z, 'volume', 2 * pi * R * h * h);
end

function n = round_even(x)
% Python's round chooses the even integer at an exact half-cell.
n = round(x);
if x - floor(x) == 0.5
    n = 2 * round(x / 2);
end
end
