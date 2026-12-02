function [seg_mid, seg_vec] = wire_nodes(length_m, n_seg)
%WIRE_NODES Midpoints and oriented element vectors of a straight axial wire.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
z = linspace(-length_m/2, length_m/2, n_seg+1)';
nodes = [zeros(n_seg+1, 2), z];
seg_mid = (nodes(1:end-1,:) + nodes(2:end,:))/2;
seg_vec = diff(nodes, 1, 1);
end
