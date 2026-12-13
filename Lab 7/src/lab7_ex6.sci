// Exercise 6: Verify Circular Convolution Property of the DFT in Scilab
clear; clc;

// Method 1: Circular convolution via DFT (FFT / IFFT)
function y = circ_conv_fft(x, h)
    N = length(x);
    if length(h) <> N then
        error("Input sequences must have equal length.");
    end
    X = fft(x);
    H = fft(h);
    y = real(ifft(X .* H));
endfunction

// Method 2: Direct time-domain circular convolution (without DFT)
function y = circ_conv_direct(x, h)
    N = length(x);
    if length(h) <> N then
        error("Input sequences must have equal length.");
    end
    y = zeros(1, N);
    for n = 0 : N - 1
        s = 0;
        for m = 0 : N - 1
            idx = pmodulo(n - m, N) + 1;
            s = s + x(m + 1) * h(idx);
        end
        y(n + 1) = s;
    end
endfunction

// --- Test Case 1: Exercise 4 sequences (N = 4) ---
g = [1, 2, 1, -1];
h = [0, 1/3, -1/3, 1/3];

y_fft_1    = circ_conv_fft(g, h);
y_direct_1 = circ_conv_direct(g, h);

mprintf("=== Test Case 1 (Exercise 4, N = 4) ===\n");
mprintf("FFT method:    [%.6f, %.6f, %.6f, %.6f]\n", y_fft_1(1), y_fft_1(2), y_fft_1(3), y_fft_1(4));
mprintf("Direct method: [%.6f, %.6f, %.6f, %.6f]\n", y_direct_1(1), y_direct_1(2), y_direct_1(3), y_direct_1(4));
mprintf("Max absolute error: %.3e\n\n", max(abs(y_fft_1 - y_direct_1)));

// --- Test Case 2: General 8-point sequences (N = 8) ---
x2 = [2, -1, 3, 0, 4, -2, 1, 5];
h2 = [1, 0.5, -0.5, 2, 0, -1, 1.5, 0.25];

y_fft_2    = circ_conv_fft(x2, h2);
y_direct_2 = circ_conv_direct(x2, h2);

mprintf("=== Test Case 2 (General N = 8) ===\n");
disp("FFT method:", y_fft_2);
disp("Direct method:", y_direct_2);
mprintf("Max absolute error: %.3e\n", max(abs(y_fft_2 - y_direct_2)));
