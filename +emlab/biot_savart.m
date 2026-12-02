function field = biot_savart(points, seg_mid, seg_vec, current, cutoff)
%BIOT_SAVART Sum midpoint current-element fields (T) at rows of XYZ points.
% The optional cutoff reproduces the warm-up's near-wire exclusion (m).
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if nargin < 5, cutoff = 0; end
if isvector(points) && numel(points) == 3, points = reshape(points, 1, 3); end
c = emlab.constants();
field = zeros(size(points));
dx = seg_vec(:,1).';
dy = seg_vec(:,2).';
dz = seg_vec(:,3).';
% Each block is [number of field points] by [number of wire elements].
for first = 1:256:size(points, 1)
    idx = first:min(first+255, size(points, 1));
    rx = points(idx,1) - seg_mid(:,1).';
    ry = points(idx,2) - seg_mid(:,2).';
    rz = points(idx,3) - seg_mid(:,3).';
    r2 = rx.^2 + ry.^2 + rz.^2;
    if cutoff > 0
        r2(r2 < cutoff^2) = Inf;
    elseif any(r2(:) == 0)
        error('emlab:SingularField', 'Field at a filament midpoint is singular.');
    end
    inv_r3 = r2.^(-1.5);
    field(idx,1) = sum((dy.*rz - dz.*ry).*inv_r3, 2);
    field(idx,2) = sum((dz.*rx - dx.*rz).*inv_r3, 2);
    field(idx,3) = sum((dx.*ry - dy.*rx).*inv_r3, 2);
end
field = (c.MU0 * current / (4*pi)) * field;
end
