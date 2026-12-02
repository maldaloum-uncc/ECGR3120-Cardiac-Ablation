function bz = on_axis_loop_bz(z, radius, current, turns)
%ON_AXIS_LOOP_BZ Exact axial field of a circular coil, in tesla.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 4 || isempty(turns), turns = 1; end
c = emlab.constants();
bz = (c.MU0 * turns * current * radius^2) ./ (2*(radius^2 + z.^2).^1.5);
end
