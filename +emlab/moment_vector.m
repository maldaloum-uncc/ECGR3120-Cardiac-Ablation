function moment = moment_vector(magnet, direction)
%MOMENT_VECTOR Magnetic dipole moment in the supplied direction, A m^2.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 1 || isempty(magnet), magnet = emlab.TipMagnet(); end
if nargin < 2 || isempty(direction), direction = [0, 0, 1]; end
direction = reshape(direction, 1, 3);
if norm(direction) == 0
    error('emlab:ZeroDirection', 'Magnet direction cannot be zero.');
end
c = emlab.constants();
magnitude = (magnet.remanence / c.MU0) * pi * magnet.radius^2 * magnet.length;
moment = magnitude * direction / norm(direction);
end
