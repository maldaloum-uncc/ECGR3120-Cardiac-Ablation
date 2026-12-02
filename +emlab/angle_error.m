function delta = angle_error(commanded, b_magnitude, catheter)
%ANGLE_ERROR Difference between the command and the achieved tip angle (rad).
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 3, catheter = []; end
delta = commanded - emlab.equilibrium_tilt(commanded, b_magnitude, catheter);
end
