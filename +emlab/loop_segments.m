function [seg_mid, seg_vec] = loop_segments(radius, centre_z, n_seg)
%LOOP_SEGMENTS Circular filament midpoints (m) and oriented chords (m), N by 3.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 2 || isempty(centre_z), centre_z = 0; end
if nargin < 3 || isempty(n_seg), n_seg = 400; end
phi = linspace(0, 2*pi, n_seg+1)';
nodes = [radius*cos(phi), radius*sin(phi), repmat(centre_z, n_seg+1, 1)];
seg_vec = diff(nodes, 1, 1);
seg_mid = (nodes(1:end-1,:) + nodes(2:end,:))/2;
end
