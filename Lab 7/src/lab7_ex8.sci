// Exercise 8: Verification of Four Linear Convolution Methods (Lx = Lg = 126)
clear; clc;

rand("seed", 7);
x = rand(1, 126);
g = rand(1, 126);

// METHOD 1: Built-in linear convolution (convol in Scilab / conv in MATLAB)
y1 = convol(x, g);          // Exact length = 126 + 126 - 1 = 251

// METHOD 2: Zero-pad by 120 -> N = 246 (< 251: WRONG due to circular aliasing!)
X2 = fft([x, zeros(1, 120)]);
G2 = fft([g, zeros(1, 120)]);
y2 = real(ifft(X2 .* G2));

// METHOD 3: Zero-pad by 125 -> N = 251 (Prime length: exact, but inefficient)
X3 = fft([x, zeros(1, 125)]);
G3 = fft([g, zeros(1, 125)]);
y3 = real(ifft(X3 .* G3));

// METHOD 4: Zero-pad by 130 -> N = 256 = 2^8 (Power of 2: exact & most efficient)
X4 = fft([x, zeros(1, 130)]);
G4 = fft([g, zeros(1, 130)]);
y4 = real(ifft(X4 .* G4));

// Compare against ground truth y1 (length 251)
err2_head = max(abs(y2(1:5) - y1(1:5)));      // Aliased first 5 samples
err2_rest = max(abs(y2(6:246) - y1(6:246)));  // Unaliased middle samples
err3      = max(abs(y3 - y1));
err4      = max(abs(y4(1:251) - y1));
tail4     = max(abs(y4(252:256)));            // Trailing zero-pad samples

mprintf("Method 1 length: %d (reference)\n", length(y1));
mprintf("Method 2 (N=246): max error on n=0..4 = %.6f (ALIASED!), n=5..245 = %.3e\n", err2_head, err2_rest);
mprintf("Method 3 (N=251): max error vs y1     = %.3e (CORRECT)\n", err3);
mprintf("Method 4 (N=256): max error on 1..251 = %.3e, tail 252..256 = %.3e (CORRECT)\n", err4, tail4);
