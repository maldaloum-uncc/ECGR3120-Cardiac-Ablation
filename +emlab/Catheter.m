function catheter = Catheter(varargin)
%CATHETER Magnetic tip with a linear torsional spring for the catheter shaft.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
c = emlab.constants();
catheter = struct('magnet', emlab.TipMagnet(), 'shaft_stiffness', c.SHAFT_STIFFNESS);
catheter = emlab.geometry_options(catheter, varargin{:});
end
