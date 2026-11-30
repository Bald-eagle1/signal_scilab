// Exercise 5: Amplitude and Phase Spectrum of Y(e^{jw})
clear; clc;

// Frequency vector from -pi to pi
w = linspace(-%pi, %pi, 1000);

// Frequency response H(e^{jw}) and input spectrum X(e^{jw})
H = 1 + exp(-%i * w);
X = 1 ./ (1 - 0.5 * exp(-%i * w));

// Output spectrum Y(e^{jw}) = H(e^{jw}) * X(e^{jw})
Y = H .* X;

// Compute Amplitude and Phase (in radians)
amp_Y = abs(Y);
phase_Y = atan(imag(Y), real(Y));

// Plot spectra
scf(1); clf();

// Amplitude Spectrum
subplot(2, 1, 1);
plot(w, amp_Y, 'b');
xgrid();
title("Amplitude Spectrum |Y(e^{jw})|");
xlabel("Frequency w (rad/sample)");
ylabel("Magnitude");

// Phase Spectrum
subplot(2, 1, 2);
plot(w, phase_Y, 'r');
xgrid();
title("Phase Spectrum arg(Y(e^{jw}))");
xlabel("Frequency w (rad/sample)");
ylabel("Phase (rad)");
