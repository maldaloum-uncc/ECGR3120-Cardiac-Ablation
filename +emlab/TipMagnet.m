function magnet = TipMagnet(varargin)
%TIPMAGNET Cylindrical NdFeB slug, with geometric and magnetic properties.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
c = emlab.constants();
magnet = struct('radius', c.TIP_MAGNET_RADIUS, 'length', c.TIP_MAGNET_LENGTH, ...
    'remanence', c.BR_NDFEB);
magnet = emlab.geometry_options(magnet, varargin{:});
magnet.volume = pi * magnet.radius^2 * magnet.length;
magnet.magnetisation = magnet.remanence / c.MU0;
magnet.moment_magnitude = magnet.magnetisation * magnet.volume;
end
