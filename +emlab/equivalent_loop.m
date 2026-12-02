function [mid, vec, current] = equivalent_loop(magnet, tilt, n_seg)
%EQUIVALENT_LOOP Bound-current loop tilted about the y-axis by tilt (rad).
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 1 || isempty(magnet), magnet = emlab.TipMagnet(); end
if nargin < 2 || isempty(tilt), tilt = 0; end
if nargin < 3 || isempty(n_seg), n_seg = 180; end
c = emlab.constants();
current = magnet.remanence / c.MU0 * magnet.length;
[mid, vec] = emlab.loop_segments(magnet.radius, 0, n_seg);
rotation = [cos(tilt), 0, sin(tilt); 0, 1, 0; -sin(tilt), 0, cos(tilt)];
mid = mid * rotation.';
vec = vec * rotation.';
end
