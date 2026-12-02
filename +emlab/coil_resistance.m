function resistance = coil_resistance(coil, sigma)
%COIL_RESISTANCE Resistance (ohm) of the wire in one navigation coil.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 1 || isempty(coil), coil = emlab.CoilPair(); end
if nargin < 2, sigma = []; end
wire_length = coil.turns * 2*pi * coil.radius;
resistance = emlab.wire_resistance(wire_length, coil.wire_area, sigma);
end
