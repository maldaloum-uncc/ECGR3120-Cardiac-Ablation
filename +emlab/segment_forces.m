function df = segment_forces(seg_mid, seg_vec, current, b_field)
%SEGMENT_FORCES Lorentz force (N) on each current-carrying segment.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if isa(b_field, 'function_handle')
    b_field = b_field(seg_mid);
end
if isvector(b_field) && numel(b_field) == 3
    b_field = repmat(reshape(b_field, 1, 3), size(seg_vec,1), 1);
end
df = current * cross(seg_vec, b_field, 2);
end
