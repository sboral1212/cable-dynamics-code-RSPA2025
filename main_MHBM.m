
%% Manuscript ID: RSPA-2025-0498.R1 %%

clear; clc;

%% PARAMETERS
p.N    = 51;
p.Nseg = p.N - 1;
p.amp  = 1;

% Forcing
p.f     = 0.2;
p.T     = 1/p.f;
p.omega = 2*pi*p.f;
p.T_f   = 60;                 % Final simulation time
p.dt    = 0.001;              % Time step

% Time vectors
p.time_td   = 20:p.dt:p.T_f;                  % time-domain window
p.time_mhbm = linspace(5*p.T, 6*p.T, 1000);   % 1 period for MHBM

% Currents
p.Uc = 0.4;
p.Vc = 0.4;

% Cable properties
p.EA    = 3.84243e8;
p.W     = 698.094;
p.rho_w = 1025;
p.d     = 0.09;
p.Cd_t  = 1.6;
p.Cd_n  = 1.6;
p.m     = 77.7066;
p.Ca    = 1;
p.m_a   = p.Ca * p.rho_w * pi * p.d^2 / 4;

% Bending stiffness EI (consistent with EA, d)
I  = pi * p.d^4 / 64;
A  = pi * p.d^2 / 4;
E  = p.EA / A;
p.EI = E * I;

% Geometry
p.L = 902.2;
p.s = linspace(0, p.L, p.N);

% Fairlead motion amplitudes 
p.Disp_amp_x = 10;
p.Disp_amp_y = 10;
p.Xdot_fairlead = p.Disp_amp_x * p.omega;
p.Ydot_fairlead = p.Disp_amp_y * p.omega;

% Harmonics & time-collocation
p.Nh_list = 9;      
p.Nt      = 32;

%% Run Multi-Harmonic Balance solver
run_mhbm(p);
