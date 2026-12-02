function field = coil_pair_field(points, coil, n_seg)
%COIL_PAIR_FIELD Magnetic field (T) from both series-driven navigation coils.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 2 || isempty(coil), coil = emlab.CoilPair(); end
if nargin < 3 || isempty(n_seg), n_seg = 400; end
if isvector(points) && numel(points) == 3, points = reshape(points, 1, 3); end
field = zeros(size(points));
for z = [-0.5, 0.5]*coil.separation
    [mid, dl] = emlab.loop_segments(coil.radius, z, n_seg);
    field = field + emlab.biot_savart(points, mid, dl, coil.turns * coil.current);
end
end
