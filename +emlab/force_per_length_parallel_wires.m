function force = force_per_length_parallel_wires(current_1, current_2, separation)
%FORCE_PER_LENGTH_PARALLEL_WIRES Attraction per unit length, N/m.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
c = emlab.constants();
force = c.MU0 * current_1 * current_2 ./ (2*pi * separation);
end
