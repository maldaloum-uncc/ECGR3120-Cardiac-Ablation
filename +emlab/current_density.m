function density = current_density(coil)
%CURRENT_DENSITY Winding current per unit conductor area (A/m^2).
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 1 || isempty(coil), coil = emlab.CoilPair(); end
density = coil.current / coil.wire_area;
end
