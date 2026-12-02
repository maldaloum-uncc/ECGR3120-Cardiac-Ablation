function depth = seating_depth(angle_error, electrode_radius, stroke)
%SEATING_DEPTH Electrode insertion depth (m) at each tip-angle error (rad).
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
c = emlab.constants();
if nargin < 2 || isempty(electrode_radius), electrode_radius = c.ELECTRODE_RADIUS; end
if nargin < 3 || isempty(stroke), stroke = c.INSERTION_STROKE; end
normal_fraction = cos(angle_error);
depth = stroke .* normal_fraction - electrode_radius .* (1 - normal_fraction);
depth = min(2*electrode_radius, max(0, depth));
end
