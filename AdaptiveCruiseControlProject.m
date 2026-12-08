%% Adaptive Cruise Control System Using Model Predictive Control


%% Adaptive Cruise Control System
% A vehicle (ego car) equipped with adaptive cruise control (ACC) has a
% sensor, such as radar, that measures the distance to the preceding
% vehicle in the same lane (lead car). The sensor also measures
% the relative velocity of the lead car. 
% The ACC system operates in the following two modes:
% * Speed control: The ego car travels at a driver-set speed.
% * Spacing control: The ego car maintains a safe distance from the lead car.

%% Simulink Model for Lead Car and Ego Car
% The dynamics for lead car and ego car are modeled in Simulink. Open the Simulink model.
mdl = 'mpcACCsystem';
open_system(mdl)


% Define the sample time, |Ts|, and simulation duration, |T|, in seconds.
Ts = 0.1;
T = 80;

% Specify the linear model for ego car.
G_ego = tf(1,[0.5,1,0]);

%%
% Specify the initial position and velocity for the two vehicles.
x0_lead = 50;   % initial position for lead car (m)
v0_lead = 25;   % initial velocity for lead car (m/s)

x0_ego = 10;   % initial position for ego car (m)
v0_ego = 20;   % initial velocity for ego car (m/s)

%% Configuration of Adaptive Cruise Control System Block
%  The inputs to the ACC system block are:
%
% * Driver-set velocity V_set
% * Time gap T_gap
% * Velocity of the ego car V_ego
% * Relative distance to the lead car D_rel (from radar)
% * Relative velocity to the lead car V_rel (from radar)
%
% The output for the ACC system is the acceleration of the ego car.

%%
% The safe distance between the lead car and the ego car
% Specify values for D_default, in meters, and T_gap, in seconds.
t_gap = 1.4;
D_default = 10;

%%
% Specify the driver-set velocity in m/s.
v_set = 30;

%%
% Considering the physical limitations of the vehicle dynamics, the
% acceleration is constrained to the range  |[-3,2]| (m/s^2).
amin_ego = -3;
amax_ego = 2;


%% Simulation Analysis
% Run the simulation.
sim(mdl)

%%
% Plot the simulation result.
sim('mpcACCsystem');

figure('Name','ACC Results');

subplot(2,1,1);
plot(v_lead.Time, v_lead.Data, 'LineWidth',1.5); hold on;
plot(v_ego.Time,  v_ego.Data,  'LineWidth',1.5);
grid on;
ylabel('Speed (m/s)');
title('Lead and ego vehicle speed');
legend('v_{lead}','v_{ego}','Location','best');

subplot(2,1,2);
plot(a_ego.Time, a_ego.Data, 'LineWidth',1.5);
grid on;
xlabel('Time (s)');
ylabel('a_{ego} (m/s^2)');
title('Ego vehicle acceleration');

