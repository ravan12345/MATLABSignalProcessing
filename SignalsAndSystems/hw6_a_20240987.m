%% KAIST EE202C 25sp HW #6 MATLAB Problem (a)
%
% @author: Bon Choe (bonjae.choe+TA@gmail.com), Kangyeon Kim (kky3528@kaist.ac.kr)
% @date  : 2025.05.26
%  
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% R E A D M E %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% This file contains skeletone code for HW #6 MATLAB Problem.
% 
% 1. We recommend using ‘Run Section (Ctrl + Enter)’ rather than ‘Run (F5)’ 
% to better understand.
% 
% 2. You do not need to submit this file as part of your assignment. It is
% provided solely to help your understanding.
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% R E A D M E %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% Environment Setup
clear; close all; clc
set(0,'defaultaxesfontsize',16);

%% [SUBPROBLEM 1] Open-Loop System Design
% This is a simple example of open-loop system design with transfer function.

% Define the plant P(s)
num = 1;                % 1
den = [1 -4 4];         % s^2 - 4s + 4
P = tf(num, den);

% Define the controller C(s) = K_p + K_d * s
K_d = 4; K_p = 1;
numK =[4 1] ; % [FILLHERE]: numerator of C(s)
denK = [1] ; % [FILLHERE]: denominator of C(s)
C = tf([6 4 1], [1 0]); %[FIXED]

% Open-loop transfer function: L(s) = C(s) * P(s)
L = C*P ; % [FILLHERE]: open-loop transfer function L(s)

disp('--- Open-loop transfer function L(s) = C(s) * P(s):');
L

%% [SUBPROBLEM 2] Closed-Loop System Design
% This is a simple example of making a feedback loop (with unit gain)
% on designed open-loop system design with transfer function.

% Closed-loop transfer function with unity feedback: T(s) = L(s) / (1 + L(s))
T = feedback(L,1) ; % [FILLHERE]: feedback function to make unity feedback loop

disp('--- Closed-loop transfer function T(s):');
T

%% [SUBPROBLEM 3] Pole-Zero Diagram
% This is a simple example of showing poles and zeros and pole-zero diagram
% for the system of interest.

figure;
pzmap(T);
grid on;
title('Pole-Zero Map of Closed-Loop System');

%% [SUBPROBLEM 4] Plotting Step Response
% This is a simple example of plotting step response of the system of
% interest.

figure;
step(T);
grid on;
xlim([0,150])
title('Step Response of Closed-Loop System');

%% [SUBPROBLEM 5] Tuning the P gain and D gain
% The initially given gains, P gain K_p = 1 and D gain K_d = 4, result in 
% an unstable system according to the criteria covered in the lecture. As a
% result, the step response in [SUBPROBLEM 4] exhibits oscillations without
% any decay.

% This time, try using different gains! Choose values of K_p and K_d that
% (1) stabilize the system, and 
% (2) make the final value of the step response equal to 0.5.
% You may find that K_p must be set to a specific value,
% whereas K_d can be any value greater than a certain integer threshold.

% Note that for a causal and rational system, stability implies that 
% all poles lie in the left-half plane (LHP), and vice versa.

% Feel free to modify 'K_p' and 'K_d' in [SUBPROBLEM 1] 
% (no need to mark them as [FIXED]).
% Then, run the entire section again. Write down your new values below:
new_K_d = 6 ; % [FILLHERE]
new_K_p = 4 ; % [FILLHERE]

%% [SUBPROBLEM 6] Tracking
% In [SUBPROBLEM 5], we selected values of K_p and K_d that stabilize the 
% system and make the final value of the step response equal to 0.5.

% This time, we aim to improve the tracking performance of the system:
% modify the controller 'C' so that the final value of the step 
% response becomes 1.

% Hint: Consider using a PID controller for 'C'. As in  [SUBPROBLEM 5], 
% your controller should stabilize the system, but now it should ensure 
% that the final value of the step response is 1.

% Feel free to modify 'C' in [SUBPROBLEM 1], and also define new variables 
% if needed (no need to mark them as [FIXED]).
% Then, run the entire section again. Write down your new controller below:
C = tf([6 4 1], [1 0]); % [FILLHERE]