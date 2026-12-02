function rise = temperature_rise(coil, h)
%TEMPERATURE_RISE Lumped steady-state temperature rise (K) under convection.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 1 || isempty(coil), coil = emlab.CoilPair(); end
if nargin < 2 || isempty(h)
    c = emlab.constants();
    h = c.H_FREE_CONVECTION;
end
rise = emlab.coil_dissipation(coil) / (h * emlab.convective_area(coil));
end
