function power = coil_dissipation(coil, sigma)
%COIL_DISSIPATION Joule heat (W) in one coil at its winding current (A).
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 1 || isempty(coil), coil = emlab.CoilPair(); end
if nargin < 2, sigma = []; end
power = coil.current^2 * emlab.coil_resistance(coil, sigma);
end
