
%% Manuscript ID: RSPA-2025-0498.R1 %%

clear; clc;

%% PARAMETERS (edit these as you like)
p.N      = 51;                % number of nodes
p.Nseg   = p.N - 1;
p.amp    = 0.1;              

% Forcing frequency as per Chen & Basu
p.f      = 0.2;
p.T      = 1/p.f;
p.omega  = 2*pi*p.f;
p.T_forcing = p.T;

p.T_f    = 100;               % final simulation time (s)
p.dt     = 0.001;             % time step
p.time   = 0:p.dt:50;         % time vector (you can also use 0:p.dt:p.T_f)

% Fairlead displacement amplitudes (Chen & Basu)
p.Disp_amp_x = 1.4;
p.Disp_amp_z = 1.4;

p.Xdot_fairlead = p.Disp_amp_x * p.omega;
p.Ydot_fairlead = p.Disp_amp_z * p.omega;

% Current velocities
p.Uc = 0.4;
p.Vc = 0.4;

% Cable properties 
p.EA    = 3.84243e7;
p.W     = 698.094;            % submerged weight per unit length
p.rho_w = 1025;
p.diam  = 0.09;

% Compute compatible EI
I  = pi*p.diam^4/64;
A  = pi*p.diam^2/4;
E  = p.EA / A;
p.EI = E * I;

% Hydrodynamic coefficients
p.Cd_t = 1.6;
p.Cd_n = 1.6;

% Mass properties
p.m   = 77.7066;              % structural mass per node/segment (as you use it)
p.Ca  = 1;
p.m_a = p.Ca * p.rho_w * pi * p.diam^2 / 4;

% Geometry
p.L   = 902.2;                % cable length
p.s   = linspace(0, p.L, p.N);
p.ds  = p.s(2) - p.s(1);

% Other
p.beta = 0.0;
p.Nh   = 9;
p.Nh_eff = 2*p.Nh + 1;
p.Nt   = 32;

%% Run simulation (all heavy work is inside this function)
run_TD(p);
