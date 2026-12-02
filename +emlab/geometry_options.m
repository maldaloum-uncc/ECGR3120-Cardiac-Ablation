function parameters = geometry_options(parameters, varargin)
%GEOMETRY_OPTIONS Apply name/value pairs to the specified geometry fields.
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
if mod(numel(varargin), 2) ~= 0
    error('emlab:GeometryOptions', 'Supply geometry parameters as name/value pairs.');
end
for i = 1:2:numel(varargin)
    name = char(varargin{i});
    if ~isfield(parameters, name)
        error('emlab:GeometryOptions', 'Unknown geometry parameter "%s".', name);
    end
    parameters.(name) = varargin{i+1};
end
end
