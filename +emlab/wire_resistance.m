function resistance = wire_resistance(length_m, area, sigma)
%WIRE_RESISTANCE DC conductor resistance (ohm) for length in m, area in m^2.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 3 || isempty(sigma)
    c = emlab.constants();
    sigma = c.SIGMA_COPPER;
end
resistance = length_m ./ (sigma .* area);
end
