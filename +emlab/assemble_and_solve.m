function v = assemble_and_solve(grid, g_r, g_z, fixed, fixed_values)
%ASSEMBLE_AND_SOLVE Apply Kirchhoff's law to every cell with unknown voltage.
% With column-major numbering, radial neighbours differ by 1 and axial
% neighbours by nr. Store each undirected conductance once before mirroring.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
nr = grid.nr;
nz = grid.nz;
count = nr * nz;
node = reshape(1:count, nr, nz);
radial = node(1:end-1,:);
axial = node(:,1:end-1);
upper = sparse([radial(:); axial(:)], [radial(:)+1; axial(:)+nr], ...
    [g_r(:); g_z(:)], count, count);
diagonal = sum(upper, 2) + sum(upper, 1)';
A = spdiags(diagonal, 0, count, count) - upper - upper';
free = ~fixed(:);
v = zeros(nr, nz);
v(fixed) = fixed_values(fixed);
rhs = -A(free, fixed(:)) * v(fixed);
v(free) = A(free, free) \ rhs;
end
