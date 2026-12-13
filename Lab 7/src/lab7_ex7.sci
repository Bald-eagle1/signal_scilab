// Exercise 7: Linear Convolution via Zero-Padded FFT vs Built-in convol()
clear; clc;

// Linear convolution using zero-padded FFT (radix-2 length for efficiency)
function y = lin_conv_fft(x, h)
    Lx = length(x);
    Lh = length(h);
    Ly = Lx + Lh - 1;
    // Choose next power of 2 >= Ly for optimal radix-2 FFT
    N = 2^ceil(log2(Ly));
    x_pad = [x, zeros(1, N - Lx)];
    h_pad = [h, zeros(1, N - Lh)];
    Y = fft(x_pad) .* fft(h_pad);
    y_full = real(ifft(Y));
    y = y_full(1:Ly);
endfunction

// --- Test Case 1: Unequal-length sequences (Lx = 5, Lh = 3) ---
x1 = [1, 2, 3, 4, 5];
h1 = [1, -1, 2];

y_fft_1  = lin_conv_fft(x1, h1);
y_conv_1 = convol(x1, h1);

mprintf("=== Test Case 1 (Lx = 5, Lh = 3, Ly = 7) ===\n");
disp("Zero-padded FFT:", y_fft_1);
disp("Scilab convol():", y_conv_1);
mprintf("Max absolute error: %.3e\n\n", max(abs(y_fft_1 - y_conv_1)));

// --- Test Case 2: Larger unequal-length sequences (Lx = 15, Lh = 9) ---
rand("seed", 42);
x2 = rand(1, 15);
h2 = rand(1, 9);

y_fft_2  = lin_conv_fft(x2, h2);
y_conv_2 = convol(x2, h2);

mprintf("=== Test Case 2 (Lx = 15, Lh = 9, Ly = 23) ===\n");
mprintf("Output length: %d\n", length(y_fft_2));
mprintf("Max absolute error vs convol(): %.3e\n", max(abs(y_fft_2 - y_conv_2)));
