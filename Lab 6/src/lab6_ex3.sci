// Exercise 3: Amplitude and Phase Spectrum of x1(n) and x2(n)
clear; clc;

// Frequency vector from -pi to pi
w = linspace(-%pi, %pi, 1000);

// DTFT of x1(n) = 0.1^n * u(n)
X1 = 1 ./ (1 - 0.1 * exp(-%i * w));

// DTFT of x2(n) = d(n) + d(n-1) + d(n-2) + d(n-3)
X2 = 1 + exp(-%i * w) + exp(-%i * 2 * w) + exp(-%i * 3 * w);

// Compute Amplitude and Phase (in radians)
amp_X1 = abs(X1);
phase_X1 = atan(imag(X1), real(X1));

amp_X2 = abs(X2);
phase_X2 = atan(imag(X2), real(X2));

// Plot spectra
scf(0); clf();

// x1(n) Amplitude Spectrum
subplot(2, 2, 1);
plot(w, amp_X1, 'b');
xgrid();
title("Amplitude Spectrum |X1(e^{jw})|");
xlabel("Frequency w (rad/sample)");
ylabel("Magnitude");

// x1(n) Phase Spectrum
subplot(2, 2, 2);
plot(w, phase_X1, 'r');
xgrid();
title("Phase Spectrum arg(X1(e^{jw}))");
xlabel("Frequency w (rad/sample)");
ylabel("Phase (rad)");

// x2(n) Amplitude Spectrum
subplot(2, 2, 3);
plot(w, amp_X2, 'b');
xgrid();
title("Amplitude Spectrum |X2(e^{jw})|");
xlabel("Frequency w (rad/sample)");
ylabel("Magnitude");

// x2(n) Phase Spectrum
subplot(2, 2, 4);
plot(w, phase_X2, 'r');
xgrid();
title("Phase Spectrum arg(X2(e^{jw}))");
xlabel("Frequency w (rad/sample)");
ylabel("Phase (rad)");
