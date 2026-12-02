function attraction = force_between_coils(coil, n_seg)
%FORCE_BETWEEN_COILS Attraction (N) on one coil from the other coil's field.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 1 || isempty(coil), coil = emlab.CoilPair(); end
if nargin < 2 || isempty(n_seg), n_seg = 720; end
offset = coil.separation/2;
ampere_turns = coil.turns * coil.current;
[mid1, dl1] = emlab.loop_segments(coil.radius, -offset, n_seg);
[mid2, dl2] = emlab.loop_segments(coil.radius, +offset, n_seg);
field = emlab.biot_savart(mid2, mid1, dl1, ampere_turns);
force = emlab.force_on_loop(mid2, dl2, ampere_turns, field);
attraction = -force(3);
end
