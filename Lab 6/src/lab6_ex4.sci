// Exercise 4: Amplitude and Phase Spectrum of H(e^{jw})
// System: y(n) + 0.1*y(n-1) + 0.2*y(n-2) = x(n)
clear; clc;

// Frequency vector from -pi to pi
w = linspace(-%pi, %pi, 1000);

// Frequency response H(e^{jw}) = 1 / (1 + 0.1*e^{-jw} + 0.2*e^{-j2w})
H = 1 ./ (1 + 0.1 * exp(-%i * w) + 0.2 * exp(-%i * 2 * w));

// Compute Amplitude and Phase (in radians)
amp_H = abs(H);
phase_H = atan(imag(H), real(H));

// Plot spectra
scf(2); clf();

// Amplitude Spectrum
subplot(2, 1, 1);
plot(w, amp_H, 'b');
xgrid();
title("Amplitude Spectrum |H(e^{jw})|");
xlabel("Frequency w (rad/sample)");
ylabel("Magnitude");

// Phase Spectrum
subplot(2, 1, 2);
plot(w, phase_H, 'r');
xgrid();
title("Phase Spectrum arg(H(e^{jw}))");
xlabel("Frequency w (rad/sample)");
ylabel("Phase (rad)");
