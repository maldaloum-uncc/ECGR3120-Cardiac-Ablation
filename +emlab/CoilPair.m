function coil = CoilPair(varargin)
%COILPAIR Coaxial navigation coils, e.g. emlab.CoilPair('current', 400).
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
c = emlab.constants();
coil = struct('radius', c.COIL_RADIUS, 'separation', c.COIL_SEPARATION, ...
    'turns', c.COIL_TURNS, 'current', c.COIL_CURRENT, 'wire_area', c.COIL_WIRE_AREA);
coil = emlab.geometry_options(coil, varargin{:});
coil.ampere_turns = coil.turns * coil.current;
coil.wire_length = coil.turns * 2*pi * coil.radius;
coil.centres = [-0.5, 0.5] * coil.separation;
end
