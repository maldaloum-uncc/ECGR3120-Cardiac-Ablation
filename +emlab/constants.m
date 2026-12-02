function c = constants()
%CONSTANTS Physical constants and baseline parameters from the course kit (SI).
% ECGR 3120 | Mohammad Aldaloum, Hosam Alhabashi, and Lulu Alrasheed
c.MU0 = 4e-7*pi;                 % H/m
c.EPS0 = 8.8541878128e-12;       % F/m
c.SIGMA_COPPER = 5.8e7;          % S/m
c.SIGMA_MYOCARDIUM = 0.54;
c.SIGMA_BLOOD = 0.70;
c.BR_NDFEB = 1.30;               % T
c.COIL_RADIUS = 0.350;           % m
c.COIL_SEPARATION = 0.350;
c.COIL_TURNS = 155;              % turns per coil
c.COIL_CURRENT = 200;            % A per turn
c.COIL_WIRE_AREA = 1.62e-4;      % m^2
c.TIP_MAGNET_RADIUS = 1e-3;      % m
c.TIP_MAGNET_LENGTH = 4e-3;
c.SHAFT_STIFFNESS = 1e-3;        % N m/rad
c.ELECTRODE_RADIUS = 2e-3;       % m
c.INSERTION_STROKE = 1.66e-3;
c.ABLATION_VOLTAGE = 25;         % V
c.LESION_THRESHOLD = 1.2e6;      % W/m^3
c.DOMAIN_RADIUS = 0.040;         % m
c.DOMAIN_HALF_HEIGHT = 0.040;
c.CELLS_PER_TIP_RADIUS = 12;
c.H_FREE_CONVECTION = 4;         % W/(m^2 K)
end
