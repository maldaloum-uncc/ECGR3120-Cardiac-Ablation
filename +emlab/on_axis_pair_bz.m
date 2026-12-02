function bz = on_axis_pair_bz(z, coil)
%ON_AXIS_PAIR_BZ Exact axial field of the two navigation coils, in tesla.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 2 || isempty(coil), coil = emlab.CoilPair(); end
offset = coil.separation/2;
bz = emlab.on_axis_loop_bz(z+offset, coil.radius, coil.current, coil.turns) ...
    + emlab.on_axis_loop_bz(z-offset, coil.radius, coil.current, coil.turns);
end
