function torque = torque_on_loop(seg_mid, seg_vec, current, b_field, origin)
%TORQUE_ON_LOOP Sum of lever-arm cross force for all loop elements, N m.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 5 || isempty(origin), origin = [0, 0, 0]; end
df = emlab.segment_forces(seg_mid, seg_vec, current, b_field);
lever_arms = seg_mid - reshape(origin, 1, 3);
torque = sum(cross(lever_arms, df, 2), 1);
end
