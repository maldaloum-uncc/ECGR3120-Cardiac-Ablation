function resistance = analytic_resistance(settings, straddling)
%ANALYTIC_RESISTANCE Closed-form spherical-electrode resistance in ohms.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 1 || isempty(settings)
    settings = emlab.AblationSettings();
end
if nargin < 2
    straddling = true;
end
if straddling
    denominator = 2 * pi * (settings.sigma_myocardium + settings.sigma_blood);
else
    denominator = 4 * pi * settings.sigma_blood;
end
resistance = (1/settings.electrode_radius - 1/settings.domain_radius) / denominator;
end
