%% =====================================================================
%  TICT4223 - Digital Image Processing (Practical)
%  ALL CODES FOR THE ICA - with a simple explanation on every line
%  ---------------------------------------------------------------------
%  HOW TO USE THIS FILE
%  - The file is split into SECTIONS. Each section starts with  %%
%  - Click inside one section and press  Ctrl + Enter  (Run Section).
%    This runs ONLY that section. Do not press F5 (Run) for the whole file.
%  - Every section reads its own image, so you can run any section alone.
%  - Anything after  %  is a comment. MATLAB does not run it.
%  - A  ;  at the end of a line hides the output in the Command Window.
%  =====================================================================


%% PART 1 - MATLAB BASICS (matrices and indexing)
% An image is just a matrix (table) of numbers. Learn matrices first.

clc;                    % clear the Command Window (the text area)
clear;                  % delete all old variables from memory
close all;              % close all open figure windows

a = [10 8 5; 3 6 7; 9 4 2]   % make a 3x3 matrix. space = next column, ; = next row
a(3,2)                  % value at row 3, column 2  -> 4
a(2,:)                  % ':' means "all". So: all of row 2 -> 3 6 7
a(1:2,3)                % rows 1 to 2, column 3 -> 5 and 7
a'                      % transpose: rows become columns
a.*2                    % multiply EVERY element by 2 (the dot = element by element)
1./a                    % 1 divided by every element
zeros(2,3)              % a 2x3 matrix full of zeros
mod(10,3)               % remainder of 10 / 3 -> 1   (in MATLAB % is a COMMENT, not modulus)
floor(4.8)              % round DOWN -> 4
who                     % list the names of your variables
whos                    % names + size + bytes + data type (class)


%% PART 2 - Q1 (a, e): READ AND DISPLAY THE 3 IMAGE TYPES

clc; clear; close all;  % fresh start

A = imread('peppers.png');      % read an RGB (colour) image. Size 384x512x3
B = imread('cameraman.tif');    % read a grayscale image. Size 256x256
[C, map] = imread('trees.tif'); % read an INDEXED image. C = numbers, map = colour table

figure;                         % open a new empty window
imshow(A);                      % show the image
title('Peppers - RGB Image');   % add a title (always add a title - easy marks)

figure;
imshow(B);
title('Cameraman - Grayscale Image');

figure;
imshow(C, map);                 % indexed image MUST be shown with its map
title('Trees - Indexed Image with Colormap');

% Q1(e): show trees without and with the colormap, side by side
figure;
subplot(1,2,1);                 % grid of 1 row, 2 columns, use position 1 (left)
imshow(C);                      % without map -> looks dark / wrong
title('Trees WITHOUT colormap');
subplot(1,2,2);                 % position 2 (right)
imshow(C, map);                 % with map -> correct colours
title('Trees WITH colormap');


%% PART 2 - Q1 (b, c, d): IMAGE INFORMATION AND PIXEL VALUES

clc; clear; close all;

A = imread('peppers.png');
B = imread('cameraman.tif');
[C, map] = imread('trees.tif');

% ---- Q1(b): imfinfo gives details stored in the file ----
info1 = imfinfo('peppers.png');     % a structure with many fields
info2 = imfinfo('cameraman.tif');
info3 = imfinfo('trees.tif');       % trees.tif holds 8 images inside...
info3 = info3(1);                   % ...so take only the first one

% print the 5 things the question asks for
fprintf('peppers  : W=%d H=%d Format=%s ColorType=%s BitDepth=%d\n', ...
    info1.Width, info1.Height, info1.Format, info1.ColorType, info1.BitDepth);
fprintf('cameraman: W=%d H=%d Format=%s ColorType=%s BitDepth=%d\n', ...
    info2.Width, info2.Height, info2.Format, info2.ColorType, info2.BitDepth);
fprintf('trees    : W=%d H=%d Format=%s ColorType=%s BitDepth=%d\n', ...
    info3.Width, info3.Height, info3.Format, info3.ColorType, info3.BitDepth);
% %d = put a whole number here, %s = put text here, \n = new line
% ... at the end of a line = "the command continues on the next line"

% ---- Q1(c): size and data type ----
size(A)         % 384 512 3  -> rows, columns, 3 colour layers
size(B)         % 256 256    -> only rows and columns (1 layer)
size(C)         % 258 350
whos A B C map  % shows Class: uint8 for images, double for map

% ---- Q1(d): interactive pixel information ----
figure;
imshow(B);
title('Cameraman - move the mouse to see pixel values');
impixelinfo;            % shows (X,Y) and value at the bottom-left of the window

% read 3 pixels by code. Order is (ROW, COLUMN)
r = [50 100 150];       % three row numbers
c = [60 120 200];       % three column numbers
for k = 1:3             % repeat for k = 1, 2, 3
    fprintf('Pixel %d: row %d, column %d, intensity %d\n', ...
        k, r(k), c(k), B(r(k), c(k)));
end
% NOTE: impixelinfo shows (X, Y) = (column, row). Do not mix them up.


%% PART 2 - Q2: CONVERSIONS BETWEEN IMAGE TYPES

clc; clear; close all;

RGB = imread('peppers.png');        % RGB image
[T, map] = imread('trees.tif');     % indexed image + its map

% ---- Q2(a) ----
G = rgb2gray(RGB);                  % RGB -> grayscale (removes colour)
[X256, map256] = rgb2ind(RGB, 256); % RGB -> indexed with 256 colours (looks almost same)
[X4, map4]     = rgb2ind(RGB, 4);   % RGB -> indexed with only 4 colours (looks like a poster)

% ---- Q2(b): 2 x 2 subplot ----
figure;
subplot(2,2,1); imshow(RGB);          title('Original RGB');
subplot(2,2,2); imshow(G);            title('Grayscale');
subplot(2,2,3); imshow(X256, map256); title('Indexed - 256 colours');
subplot(2,2,4); imshow(X4, map4);     title('Indexed - 4 colours');

% ---- Q2(c): trees indexed -> RGB -> grayscale ----
TreesRGB  = ind2rgb(T, map);        % indexed -> RGB (result is double, 0 to 1)
TreesGray = rgb2gray(TreesRGB);     % RGB -> grayscale
% (another way: TreesGray = ind2gray(T, map);)

figure;
subplot(1,3,1); imshow(T, map);     title('Original Indexed Trees');
subplot(1,3,2); imshow(TreesRGB);   title('Trees as RGB');
subplot(1,3,3); imshow(TreesGray);  title('Trees as Grayscale');

% ---- Q2(d): grayscale -> 3-channel array ----
G3 = cat(3, G, G, G);   % join 3 copies of G along dimension 3 (the layer dimension)
size(G3)                % now 384 512 3 - looks gray, but has 3 layers like RGB
figure; imshow(G3); title('Grayscale as 3-channel RGB array');

% ---- Q2(e): binary image with threshold 0.5 ----
Gd = im2double(G);      % change 0..255 to 0..1  (so 0.5 is the middle)
BW = Gd > 0.5;          % each pixel: brighter than 0.5 -> 1 (white), else 0 (black)
% same result: BW = im2bw(G, 0.5);

figure;
subplot(1,2,1); imshow(G);  title('Grayscale');
subplot(1,2,2); imshow(BW); title('Binary - threshold 0.5');


%% PART 3 - Q3: double vs im2double (DATA TYPES)
% RULE:  uint8 image -> numbers 0 to 255
%        double image -> imshow expects numbers 0 to 1
%        double(I)    -> changes type ONLY  (still 0..255)
%        im2double(I) -> changes type AND divides by 255  (0..1)

clc; clear; close all;

I = imread('cameraman.tif');    % uint8, values 0..255

% ---- Q3(a) ----
D = double(I);                  % type = double, values still 0..255
N = im2double(I);               % type = double, values 0..1

whos I D N                      % compare the Class column
% I(:) puts all pixels in one long column, so min/max checks the whole image
fprintf('I: min %d, max %d\n', min(I(:)), max(I(:)));
fprintf('D: min %f, max %f\n', min(D(:)), max(D(:)));
fprintf('N: min %f, max %f\n', min(N(:)), max(N(:)));

% ---- Q3(b) ----
figure;
subplot(2,2,1); imshow(I);          title('I - uint8');
subplot(2,2,2); imshow(D);          title('D = double(I) - almost all WHITE');
subplot(2,2,3); imshow(D, [0 255]); title('D with display range [0 255]');
subplot(2,2,4); imshow(N);          title('N = im2double(I)');
% D looks white because imshow thinks every value above 1 is white.
% Giving [0 255] tells imshow the correct range, so it looks normal.

% ---- Q3(c) ----
figure; imshow(D/255); title('D / 255');   % D/255 is the same as N
fprintf('D/255 range: %f to %f\n', min(D(:)/255), max(D(:)/255));

% ---- Q3(d) ----
M = im2uint8(N);                % double 0..1 -> uint8 0..255 (multiply by 255)
imwrite(M, 'gray_modified.png');% save it as a file
figure;
subplot(1,2,1); imshow(I); title('Original I');
subplot(1,2,2); imshow(M); title('im2uint8(N)');
fprintf('Same as original? %d\n', isequal(I, M));   % 1 = yes, 0 = no

% ---- Q3(e): predict, then check ----
a = 0.5;
double(a)       % 0.5     (already double, no change)
im2double(a)    % 0.5     (already double, no scaling)
uint8(a)        % 1       (uint8 rounds 0.5 up)
im2uint8(a)     % 128     (0.5 x 255 = 127.5 -> rounds to 128)
class(uint8(a)) % shows the data type as text: 'uint8'

% ---- Q3(f) ----
a = uint8(0.8)  % 1       (0.8 rounds to 1)
double(a)       % 1       (only type changes)
im2double(a)    % 0.0039  (1 / 255 - it is scaled)


%% PART 4 - Q4: imshow vs imagesc, COLORMAPS, SAVING

clc; clear; close all;

B = [0 50 100; 150 200 255];    % a small 2x3 "image" (double type)

% ---- Q4(a) ----
figure;
subplot(1,3,1);
imshow(B);                      % double -> expects 0..1 -> mostly white
colormap(gca, gray);            % gca = "this axes only"
title('imshow(B)');

subplot(1,3,2);
imshow(B, [0 255]);             % correct range -> correct gray shades
colormap(gca, gray);
title('imshow(B,[0 255])');

subplot(1,3,3);
imagesc(B);                     % scales smallest->darkest, largest->brightest automatically
colormap(gca, gray);
title('imagesc(B)');

% ---- Q4(b), (c), (f) ----
figure;
subplot(1,3,1); imagesc(B); colormap(gca, gray);   colorbar; title('Gray');
subplot(1,3,2); imagesc(B); colormap(gca, jet);    colorbar; title('Jet');
subplot(1,3,3); imagesc(B); colormap(gca, spring); colorbar; title('Spring');
% colorbar = the bar at the side that shows which colour = which number
saveas(gcf, 'display_comparison.png');   % Q4(f): gcf = current figure. Saves the WHOLE window

% ---- Q4(d) ----
figure;
imagesc(B);
colormap(gray);
colorbar;
axis image;     % keep pixels square (correct shape, not stretched)
axis off;       % hide axis lines, numbers and tick marks
title('axis image + axis off');

% ---- Q4(e) ----
I = imread('cameraman.tif');
imwrite(I, 'cameraman_copy.png');       % save the IMAGE matrix as a file
I2 = imread('cameraman_copy.png');      % read the saved file again
figure; imshow(I2); title('Saved copy - cameraman_copy.png', 'Interpreter', 'none');
% imwrite = save an image matrix.  saveas = save a whole figure window.


%% PART 5 - Q5: BIT-PLANE SLICING
% Each pixel (0..255) is stored as 8 bits. Bit 0 = LSB (weight 1), Bit 7 = MSB (weight 128).
% A bit plane = a black/white picture made from ONE bit of every pixel.
% Formula:  bit k = mod( floor( D / 2^k ), 2 )

clc; clear; close all;

I = imread('cameraman.tif');

% ---- Q5(a): 150 in binary ----
b = dec2bin(150, 8)         % '10010110'  (8 digits)
% bits that are 1: bit 7 (128) + bit 4 (16) + bit 2 (4) + bit 1 (2) = 150
bits    = bitget(uint8(150), 1:8)   % the 8 bits from LSB to MSB: 0 1 1 0 1 0 0 1
weights = 2.^(0:7)                  % 1 2 4 8 16 32 64 128
sum(bits .* weights)                % multiply and add -> 150 (check is correct)

% ---- Q5(b): extract all 8 planes ----
D = double(I);              % MUST be double() NOT im2double() - we need 0..255
planes = zeros(256, 256, 8);% empty box for 8 planes (one layer each)
for k = 0:7                 % k = bit number 0 to 7
    planes(:,:,k+1) = mod(floor(D / 2^k), 2);
    % D / 2^k   -> shift the bits to the right by k
    % floor     -> remove the decimal part
    % mod(...,2)-> keep only the last bit (0 or 1)
    % k+1       -> MATLAB layers start at 1, so bit 0 is layer 1
end

% ---- Q5(c): original + 8 planes in a 3x3 grid ----
figure;
subplot(3,3,1); imshow(I); title('Original');
for k = 0:7
    subplot(3,3,k+2);                    % positions 2 to 9
    imshow(planes(:,:,k+1));
    title(sprintf('Bit %d (weight %d)', k, 2^k));   % sprintf builds the text
end
sgtitle('Bit-Plane Slicing');            % one big title over all subplots

% ---- Q5(d): rebuild the image ----
R = zeros(256, 256);
for k = 0:7
    R = R + planes(:,:,k+1) * 2^k;       % add (plane x its weight)
end
R = uint8(R);                            % back to uint8 to show and compare

% ---- Q5(e): only bits 5, 6, 7 ----
Ap = planes(:,:,6)*32 + planes(:,:,7)*64 + planes(:,:,8)*128;  % bit5=layer6, bit6=layer7, bit7=layer8
Ap = uint8(Ap);

figure;
subplot(1,3,1); imshow(I);  title('Original');
subplot(1,3,2); imshow(R);  title('Rebuilt from all 8 bits');
subplot(1,3,3); imshow(Ap); title('Approx from bits 5, 6, 7');
% The approximation still looks like the cameraman (high bits hold most detail),
% but it has only 8 gray levels, so smooth areas look blocky.

% ---- Q5(f): exact match? ----
fprintf('Exact match: %d\n', isequal(I, R));              % 1 = exact
fprintf('Different pixels: %d\n', nnz(double(I) - double(R)));  % nnz = count non-zero -> 0


%% PART 6 - Q6: FOLDERS AND LOOPS
% Before running: make a folder named  input_images  next to this file,
% and put at least 3 .jpeg images inside it.

clc; clear; close all;

onion = imread('onion.png');
figure; imshow(onion); title('Onion');

inFolder  = 'input_images';             % folder with the input .jpeg files
outFolder = 'Answer';                   % folder to save results

if ~exist(outFolder, 'dir')             % ~ means NOT. "if the folder does not exist..."
    mkdir(outFolder);                   % ...make it
end

% ---- Q6(a) ----
files = dir(fullfile(inFolder, '*.jpeg'));   % list all .jpeg files. * = any name
% fullfile joins folder + name with the correct \ or /
fprintf('Number of JPEG files: %d\n', length(files));

for k = 1:length(files)                 % loop over every file
    % ---- Q6(b) ----
    name = files(k).name;               % file name, e.g. 'cat.jpeg'
    img  = imread(fullfile(inFolder, name));
    figure; imshow(img);
    title(name, 'Interpreter', 'none'); % 'none' stops _ from making subscript text
    pause(1);                           % wait 1 second

    % ---- Q6(c) ----
    if size(img, 3) == 3                % 3 layers -> RGB image
        g = rgb2gray(img);              % convert to gray
    else                                % 1 layer -> already gray
        g = img;                        % keep it as it is
    end
    g = imresize(g, [128 128]);         % resize to 128 x 128 pixels
    [~, base, ~] = fileparts(name);     % split 'cat.jpeg' -> base = 'cat'  (~ = ignore)
    outName = [base '_gray_128.png'];   % [ ] joins text -> 'cat_gray_128.png'
    imwrite(g, fullfile(outFolder, outName));
    fprintf('Saved %s\n', outName);
end


%% PART 7 - POINT OPERATIONS (brightness, negative, contrast, log, gamma)
% Point operation = each new pixel depends ONLY on its own old value.
% r = old value, s = new value

clc; clear; close all;

A = imread('peppers.png');
I = rgb2gray(A);                        % work in grayscale

% 1. Brightness / histogram sliding:  s = r + 50  or  s = r - 50
bright = imadd(I, 50);                  % add 50 to every pixel. 230+50 -> 255 (clipped)
dark   = imsubtract(I, 50);             % subtract 50. 30-50 -> 0 (clipped)

% 2. Negative:  s = 255 - r
neg = imcomplement(I);                  % dark <-> bright. 200 -> 55

% 3. Contrast stretching
cs = imadjust(I, [0.2 0.8], [0 1]);     % input 0.2..0.8 is stretched to 0..1 (more contrast)
% values below 0.2 become black, values above 0.8 become white

% 4. Log transformation:  s = c * log(1 + r)
D = im2double(I);                       % log and gamma need values 0..1
c = 1 / log(2);                         % this c keeps 0 -> 0 and 1 -> 1
logI = c * log(1 + D);                  % brightens dark parts strongly. log = natural log

% 5. Gamma (power-law):  s = r ^ gamma
gB = D .^ 0.5;                          % gamma < 1 -> BRIGHTER
gD = D .^ 2.0;                          % gamma > 1 -> DARKER
% .^ = power of each element

figure;
subplot(2,4,1); imshow(I);      title('Original');
subplot(2,4,2); imshow(bright); title('Brightness +50');
subplot(2,4,3); imshow(dark);   title('Brightness -50');
subplot(2,4,4); imshow(neg);    title('Negative');
subplot(2,4,5); imshow(cs);     title('Contrast stretching');
subplot(2,4,6); imshow(logI);   title('Log transform');
subplot(2,4,7); imshow(gB);     title('Gamma 0.5 (brighter)');
subplot(2,4,8); imshow(gD);     title('Gamma 2.0 (darker)');

% Image + histogram (shows "sliding": the histogram moves right when brighter)
figure;
subplot(2,2,1); imshow(I);      title('Original');
subplot(2,2,2); imhist(I);      title('Histogram - original');
subplot(2,2,3); imshow(bright); title('Brightness +50');
subplot(2,2,4); imhist(bright); title('Histogram - moved right');

% imadjust with gamma as the 4th input
K = imadjust(I, [0 0.4], [0 0.8], 0.2);  % gamma 0.2 (<1) -> brighter
L = imadjust(I, [0 0.4], [0 0.8], 1.2);  % gamma 1.2 (>1) -> darker
figure;
subplot(1,2,1); imshow(K); title('imadjust gamma 0.2');
subplot(1,2,2); imshow(L); title('imadjust gamma 1.2');


%% PART 8 - HISTOGRAM EQUALIZATION AND CLAHE
% Histogram = bar chart of how many pixels have each gray value (0..255).
% histeq      = spreads the values over the full range (whole image at once)
% adapthisteq = CLAHE: works on small tiles + limits contrast -> more natural

clc; clear; close all;

I = imread('cameraman.tif');    % must be grayscale for imhist / histeq
K = histeq(I);                  % global histogram equalization
J = adapthisteq(I);             % CLAHE (adaptive)

figure;
subplot(3,2,1); imshow(I); title('Original Image');
subplot(3,2,2); imhist(I); title('Histogram of Original');
subplot(3,2,3); imshow(K); title('Equalized (histeq)');
subplot(3,2,4); imhist(K); title('Histogram of Equalized');
subplot(3,2,5); imshow(J); title('CLAHE (adapthisteq)');
subplot(3,2,6); imhist(J); title('Histogram of CLAHE');


%% PART 9 - NOISE AND SMOOTHING FILTERS
% A filter uses a small window (kernel) of neighbours, e.g. 3x3.
% Average  -> mean of the window       -> blurs, OK for Gaussian noise
% Gaussian -> weighted mean (centre more) -> softer blur
% Median   -> middle value of the window -> BEST for salt & pepper, keeps edges

clc; clear; close all;

I = imread('cameraman.tif');

% Add noise
G = imnoise(I, 'gaussian', 0, 0.01);    % Gaussian noise: mean 0, variance 0.01 (grainy)
S = imnoise(I, 'salt & pepper', 0.05);  % 5% of pixels become pure white or black dots

% 1. Average (mean) filter
H = fspecial('average', [3 3]);         % make a 3x3 kernel, every value 1/9 = 0.1111
disp(H);                                % print the kernel
Gavg = imfilter(G, H, 'replicate');     % apply the kernel. 'replicate' copies edge pixels
Savg = imfilter(S, H, 'replicate');     % (without 'replicate' the border gets dark)

% 2. Gaussian smoothing
Ggau = imgaussfilt(G, 1);               % sigma = 1. Bigger sigma = more blur
Sgau = imgaussfilt(S, 1);
% other way: K = fspecial('gaussian', [3 3], 0.5); out = imfilter(I, K, 'replicate');

% 3. Median filter
Gmed = medfilt2(G, [3 3]);              % 3x3 window, take the middle value
Smed = medfilt2(S, [3 3]);              % removes the dots almost completely

figure;
subplot(3,3,1); imshow(I);    title('Original');
subplot(3,3,2); imshow(G);    title('Gaussian noise');
subplot(3,3,3); imshow(S);    title('Salt & pepper noise');
subplot(3,3,4); imshow(Gavg); title('Gaussian -> Average');
subplot(3,3,5); imshow(Savg); title('S&P -> Average');
subplot(3,3,6); imshow(Ggau); title('Gaussian -> Gaussian filter');
subplot(3,3,7); imshow(Sgau); title('S&P -> Gaussian filter');
subplot(3,3,8); imshow(Gmed); title('Gaussian -> Median');
subplot(3,3,9); imshow(Smed); title('S&P -> Median (BEST)');

% Effect of kernel size and sigma
figure;
subplot(1,3,1); imshow(imfilter(I, fspecial('average',[3 3]), 'replicate')); title('Average 3x3');
subplot(1,3,2); imshow(imfilter(I, fspecial('average',[7 7]), 'replicate')); title('Average 7x7 (more blur)');
subplot(1,3,3); imshow(imgaussfilt(I, 3));                                     title('Gaussian sigma 3');

% Sharpening (opposite of smoothing: makes edges stronger)
sharp = imsharpen(I);
figure;
subplot(1,2,1); imshow(I);     title('Original');
subplot(1,2,2); imshow(sharp); title('Sharpened (imsharpen)');


%% EXTRA - IMAGE TO FALSE COLOUR WITH A COLORMAP (from color.m notes)

clc; clear; close all;

I = imread('peppers.png');
G = rgb2gray(I);
J1 = ind2rgb(G, jet(256));      % use gray values as colour-table rows -> jet colours
J2 = ind2rgb(G, spring(256));   % same with spring colours
figure;
subplot(1,3,1); imshow(G);  title('Grayscale');
subplot(1,3,2); imshow(J1); title('Jet colormap');
subplot(1,3,3); imshow(J2); title('Spring colormap');

% Quick display with imagesc
figure;
imagesc(G);         % show using scaled values
axis image;         % correct shape
axis off;           % hide axes
colormap(gray);     % gray colours
colorbar;           % scale bar
title('imagesc with gray colormap');
