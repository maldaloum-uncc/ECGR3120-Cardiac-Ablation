function force = force_on_loop(seg_mid, seg_vec, current, b_field)
%FORCE_ON_LOOP Total magnetic force (N), from a field vector or function.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
force = sum(emlab.segment_forces(seg_mid, seg_vec, current, b_field), 1);
end
