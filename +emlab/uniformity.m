function fraction = uniformity(field_magnitudes, reference)
%UNIFORMITY Peak-to-peak field variation divided by the reference field.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
values = field_magnitudes(:);
if nargin < 2 || isempty(reference), reference = mean(values); end
fraction = (max(values) - min(values)) / reference;
end
