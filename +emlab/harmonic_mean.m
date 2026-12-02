function sigma_face = harmonic_mean(sigma_a, sigma_b)
%HARMONIC_MEAN Conductivity across two half-cells in series (S/m).
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
sigma_face = 2 .* sigma_a .* sigma_b ./ (sigma_a + sigma_b);
end
