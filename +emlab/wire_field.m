function field = wire_field(points, seg_mid, seg_vec, current)
%WIRE_FIELD Warm-up Biot-Savart calculation, skipping distances below 1 pm.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
field = emlab.biot_savart(points, seg_mid, seg_vec, current, 1e-12);
end
