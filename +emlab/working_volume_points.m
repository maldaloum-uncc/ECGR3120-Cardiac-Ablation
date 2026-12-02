function points = working_volume_points(half_width, n)
%WORKING_VOLUME_POINTS XYZ rows on a cubic grid, with z changing fastest.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 1 || isempty(half_width), half_width = 0.050; end
if nargin < 2 || isempty(n), n = 7; end
s = linspace(-half_width, half_width, n);
[z, y, x] = ndgrid(s, s, s);
points = [x(:), y(:), z(:)];
end
