%% KAIST EE202C 25sp HW #5 MATLAB Problem (a)
%
% @author: Bon Choe (bonjae.choe+TA@gmail.com), Kangyeon Kim (kky3528@kaist.ac.kr)
% @date  : 2025.05.11
%  
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% R E A D M E %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% This file contains skeleton code for HW #5 MATLAB Problem (a)
% 
% 1. You only need to fill in your code in the spaces marked by [FILLHERE].
% 
% 2. In the case that you change any outside of [FILLHERE],
% please MARK YOUR CHANGES with [FIXED].
%
% 3. We recommend using ‘Run Section (Ctrl + Enter)’ rather than ‘Run (F5)’.
% It will help you better understand the overall content by checking the
% result and plots of each section step by step.
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% R E A D M E %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% Environment Setup
clear; close all; clc
set(0,'defaultaxesfontsize',16);

%% [SUBPROBLEM 1] Sampling

syms t                                          % Define a symbolic variable for time
f0 = 500;                                       % Frequency component of the analog signal (in Hz)
x_analog = 2 - cos(pi*f0*t) - sin(2*pi*f0*t);   % Symbolic expression of the analog signal

fsim = 20000;                                   % Simulation frequency used to generate high-resolution x(t)
T = 0:1/fsim:1;                                 % Time vector
L_plot = fsim*0.01;                             % Number of points to plot the first 0.01 seconds of x(t)

x = double(subs(x_analog, t, T));               % Simulated signal x(t)

fs = 500;  %[FIXED]                                    % Sampling frequency
assert(mod(fsim, fs) == 0, 'Invalid sampling frequency: fs must be a divisor of fsim (i.e., fsim %% fs == 0).');
delta = floor(fsim/fs);
y = x(1:delta:length(T)) ;% [FILLHERE]: Sampled signal y(t) obtained from x(t)
T2 = T(1):delta/fsim:T(L_plot);                 % Time vector for the sampled signal

figure(1);
plot(T(1:L_plot), x(1:L_plot), 'Color', 'k');
hold on 
scatter(T2, y(1:length(T2)), 'filled', 'MarkerFaceColor', [0 0.5 0])
xlabel('t(s)')
legend('Analog signal x(t)', 'Sampled signal y(t)')
hold off

%% [SUBPROBLEM 2] Approximating the FT of signals

dtx = 1/fsim;
X = fftshift(abs(fft(x)))*dtx;% [FILLHERE]: Approximate CTFT magnitude spectrum of x(t) using FFT
fx = linspace(-fsim/2, fsim/2, length(fft(x)));% [FILLHERE]: Frequency vector for X (from -fsim/2 to fsim/2)
fx = fx/1000;                               % Convert into KHz

dty = 1/fs;
Y = fftshift(abs(fft(y)))*dty;              % Apply FFT to y(t) and scale it as if approximating CTFT — for visual comparison with x(t)'s spectrum                   
fy = linspace(-fs/2, fs/2, length(fft(y)));% [FILLHERE]: Frequency vector for Y (from -fs/2 to fs/2)
fy = fy/1000;                               % Convert into KHz

figure(2);
subplot(1,2,1);
plot(fx, X, 'Color', 'b');
xlabel('\bf f (KHz)')
ylabel('|X(f)|')
axis equal square                           % Fix axis ratio: equal width and height

subplot(1,2,2);
plot(fy, Y, 'Color', 'b');
xlabel('\bf f (kHz)')
ylabel('|Y(f)|')
axis equal square

%% [SUBPROBLEM 3] Reconstruction using sinc interpolation

x_r = zeros(1,length(x));                   % Reconstructed signal x_r(t)
for k = 1:length(y)
    x_r =x_r + y(k) * sinc(fs * (T - (k-1)/fs));% [FILLHERE]: Reconstruct the signal using sinc interpolation
end

figure(3);
plot(T(1:L_plot), x(1:L_plot), 'Color', 'k', 'LineWidth', 1.5);
hold on
scatter(T2, y(1:length(T2)), 'filled', 'MarkerFaceColor', [0 0.5 0])
xlabel('t(s)')
plot(T(1:L_plot), x_r(1:L_plot), 'Color', 'r', 'LineWidth', 1.5);
xlabel('t(s)')
legend('Analog signal x(t)', 'Sampled signal y(t)', 'Reconstructed signal x_r(t)')
hold off

%% [SUBPROBLEM 4] Try a new sampling frequency fs in line 36
% In this problem, the originally given sampling frequency fs = 5000 Hz 
% allows X and Y to have similar frequency components in [SUBPROBLEM 2], 
% so the signal can be accurately reconstructed in [SUBPROBLEM 3].

% This time, try using a different sampling frequency so that aliasing is observed after reconstruction:

% Note 1: As enforced by the assert function in line 37, the sampling
% frequency must be a divisor of fsim = 20000 Hz (e.g., 500, 1000, 5000).

% Note 2: Choose a sampling frequency below the Nyquist rate, as defined by 
% the Nyquist–Shannon sampling theorem. If you do so, you will observe that
% aliasing occurs: X and Y exhibit different frequency components in 
% [SUBPROBLEM 2], and the reconstruction fails in [SUBPROBLEM 3].

% Feel free to modify 'fs' in [SUBPROBLEM 1] (no need to mark it as [FIXED]) and 
% run the whole section again. Write down your new sampling frequency below:
new_fs = 500; % [FILLHERE]
