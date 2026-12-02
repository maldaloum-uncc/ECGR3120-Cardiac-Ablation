function area = convective_area(coil)
%CONVECTIVE_AREA Exposed area (m^2) of a square-section toroidal winding.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 1 || isempty(coil), coil = emlab.CoilPair(); end
bundle_side = sqrt(coil.turns * coil.wire_area);
area = 2*pi * coil.radius * 4*bundle_side;
end
