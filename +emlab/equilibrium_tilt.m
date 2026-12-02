function theta = equilibrium_tilt(commanded, b_magnitude, catheter)
%EQUILIBRIUM_TILT Tip angle (rad) where magnetic and elastic torques balance.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 3 || isempty(catheter), catheter = emlab.Catheter(); end
if commanded <= 0 || b_magnitude == 0
    theta = 0;
    return
end
if b_magnitude < 0
    error('emlab:NegativeField', 'Field magnitude cannot be negative.');
end
m = norm(emlab.moment_vector(catheter.magnet));
residual = @(angle) catheter.shaft_stiffness * angle ...
    - m * b_magnitude * sin(commanded - angle);
theta = fzero(residual, [0, commanded], optimset('TolX', 1e-12));
end
