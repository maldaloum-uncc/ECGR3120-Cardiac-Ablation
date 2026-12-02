function magnitude = long_wire_closed_form(r, current)
%LONG_WIRE_CLOSED_FORM Infinite straight-wire magnetic field magnitude (T).
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
c = emlab.constants();
magnitude = c.MU0 * current ./ (2*pi*r);
end
