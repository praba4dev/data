%% =====================================================================
%  DIP ICA - MOST IMPORTANT CODES ONLY (short version)
%  Click inside a section and press Ctrl + Enter to run only that section.
%  =====================================================================


%% 1. READ, SHOW, INFO  (Q1)
clc; clear; close all;          % clear screen, variables, windows

A = imread('peppers.png');      % RGB image (384x512x3)
B = imread('cameraman.tif');    % grayscale image (256x256)
[C, map] = imread('trees.tif'); % indexed image: numbers + colour table (map)

figure; imshow(A);      title('RGB - Peppers');
figure; imshow(B);      title('Grayscale - Cameraman');
figure; imshow(C, map); title('Indexed - Trees');   % indexed needs its map

info = imfinfo('peppers.png')   % width, height, format, colour type, bit depth
size(A)                         % dimensions
whos A B C                      % size + data type (uint8)

figure; imshow(B); title('Pixel info'); impixelinfo;  % hover to see values
B(100, 150)                     % value at row 100, column 150


%% 2. CONVERSIONS  (Q2)
clc; clear; close all;

RGB = imread('peppers.png');
[T, map] = imread('trees.tif');

G  = rgb2gray(RGB);              % RGB -> gray
[X4, map4] = rgb2ind(RGB, 4);    % RGB -> indexed, 4 colours
TR = ind2rgb(T, map);            % indexed -> RGB
G3 = cat(3, G, G, G);            % gray -> 3 layers
BW = im2double(G) > 0.5;         % gray -> binary (threshold 0.5)

figure;
subplot(2,2,1); imshow(RGB);     title('RGB');
subplot(2,2,2); imshow(G);       title('Gray');
subplot(2,2,3); imshow(X4,map4); title('Indexed 4 colours');
subplot(2,2,4); imshow(BW);      title('Binary 0.5');


%% 3. double vs im2double  (Q3)
clc; clear; close all;

I = imread('cameraman.tif');     % uint8, 0..255
D = double(I);                   % double, STILL 0..255 -> imshow shows white
N = im2double(I);                % double, 0..1 -> imshow shows correctly

figure;
subplot(1,3,1); imshow(D);          title('double(I) - white');
subplot(1,3,2); imshow(D,[0 255]);  title('double(I) with [0 255]');
subplot(1,3,3); imshow(N);          title('im2double(I)');

M = im2uint8(N);                 % back to uint8
imwrite(M, 'gray_modified.png'); % save
isequal(I, M)                    % 1 = same

% uint8(0.5)=1   im2uint8(0.5)=128   uint8(0.8)=1   im2double(uint8(0.8))=0.0039


%% 4. imshow vs imagesc + COLORMAP + SAVE  (Q4)
clc; clear; close all;

B = [0 50 100; 150 200 255];
figure;
subplot(1,3,1); imagesc(B); colormap(gca,gray);   colorbar; title('Gray');
subplot(1,3,2); imagesc(B); colormap(gca,jet);    colorbar; title('Jet');
subplot(1,3,3); imagesc(B); colormap(gca,spring); colorbar; title('Spring');
axis image; axis off;            % square pixels; hide axes
saveas(gcf, 'display_comparison.png');   % save whole figure window


%% 5. BIT-PLANE SLICING  (Q5)  - very important
clc; clear; close all;

I = imread('cameraman.tif');
dec2bin(150, 8)                  % '10010110' = 128+16+4+2

D = double(I);                   % use double(), NOT im2double()
P = zeros(256, 256, 8);
for k = 0:7
    P(:,:,k+1) = mod(floor(D / 2^k), 2);   % get bit k of every pixel
end

figure;
subplot(3,3,1); imshow(I); title('Original');
for k = 0:7
    subplot(3,3,k+2); imshow(P(:,:,k+1));
    title(sprintf('Bit %d (weight %d)', k, 2^k));
end

R = zeros(256, 256);
for k = 0:7
    R = R + P(:,:,k+1) * 2^k;    % rebuild: plane x weight, then add
end
R = uint8(R);
Ap = uint8(P(:,:,6)*32 + P(:,:,7)*64 + P(:,:,8)*128);   % only bits 5,6,7

figure;
subplot(1,3,1); imshow(I);  title('Original');
subplot(1,3,2); imshow(R);  title('Rebuilt (all bits)');
subplot(1,3,3); imshow(Ap); title('Bits 5,6,7 only');
isequal(I, R)                    % 1 = exact


%% 6. POINT OPERATIONS  - very important
clc; clear; close all;

I = rgb2gray(imread('peppers.png'));
D = im2double(I);                % log and gamma need 0..1

bright = imadd(I, 50);                  % brighter (clipped at 255)
dark   = imsubtract(I, 50);             % darker (clipped at 0)
neg    = imcomplement(I);               % negative: 255 - r
cs     = imadjust(I, [0.2 0.8], [0 1]); % contrast stretching
logI   = (1/log(2)) * log(1 + D);       % log: brightens dark parts
gB     = D .^ 0.5;                      % gamma < 1 -> brighter
gD     = D .^ 2;                        % gamma > 1 -> darker

figure;
subplot(2,4,1); imshow(I);      title('Original');
subplot(2,4,2); imshow(bright); title('Bright +50');
subplot(2,4,3); imshow(dark);   title('Dark -50');
subplot(2,4,4); imshow(neg);    title('Negative');
subplot(2,4,5); imshow(cs);     title('Contrast stretch');
subplot(2,4,6); imshow(logI);   title('Log');
subplot(2,4,7); imshow(gB);     title('Gamma 0.5');
subplot(2,4,8); imshow(gD);     title('Gamma 2');


%% 7. HISTOGRAM EQUALIZATION + CLAHE
clc; clear; close all;

I = imread('cameraman.tif');
K = histeq(I);                   % spread histogram (whole image)
J = adapthisteq(I);              % CLAHE (small tiles, more natural)

figure;
subplot(3,2,1); imshow(I); title('Original');  subplot(3,2,2); imhist(I); title('Hist original');
subplot(3,2,3); imshow(K); title('histeq');    subplot(3,2,4); imhist(K); title('Hist histeq');
subplot(3,2,5); imshow(J); title('CLAHE');     subplot(3,2,6); imhist(J); title('Hist CLAHE');


%% 8. NOISE + FILTERS  - very important (newest lesson)
clc; clear; close all;

I = imread('cameraman.tif');
G = imnoise(I, 'gaussian', 0, 0.01);     % grainy noise
S = imnoise(I, 'salt & pepper', 0.05);   % white/black dots

H    = fspecial('average', [3 3]);       % 3x3 mean kernel (all 1/9)
Savg = imfilter(S, H, 'replicate');      % average filter
Sgau = imgaussfilt(S, 1);                % Gaussian filter, sigma 1
Smed = medfilt2(S, [3 3]);               % median filter -> BEST for salt & pepper

figure;
subplot(2,3,1); imshow(I);    title('Original');
subplot(2,3,2); imshow(G);    title('Gaussian noise');
subplot(2,3,3); imshow(S);    title('Salt & pepper noise');
subplot(2,3,4); imshow(Savg); title('Average filter');
subplot(2,3,5); imshow(Sgau); title('Gaussian filter');
subplot(2,3,6); imshow(Smed); title('Median filter (best)');

figure; imshow(imsharpen(I)); title('Sharpened');   % sharpening
