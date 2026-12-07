%% Q3 - CORRECTED CODE (short comments)
% Click inside a section, press Ctrl + Enter to run it.
% % = comment.   ; = do not print the result.


%% 1. READ, SHOW, PIXEL INFO
clc;                            % clear the Command Window
clear;                          % delete old variables
close all;                      % close old figure windows

a = imread('coins.png');        % load image into a matrix
figure;                         % open a new window
h = imshow(a);                  % show image (h = its handle)
title('Coins');                 % title = easy marks
impixelinfo(h);                 % hover to see pixel value (X = col, Y = row)
info = imfinfo('coins.png')     % width, height, format, bit depth

[b, bmap] = imread('trees.tif');% indexed image: numbers + colour map
figure; imshow(b, bmap);        % indexed must be shown with its map
title('Trees - indexed');


%% 2. IMAGE CONVERSIONS
clc; clear; close all;

a = imread('peppers.png');       % RGB, 384x512x3
b = imread('cameraman.tif');     % gray, 256x256 (no rgb2gray here)
[c, cmap] = imread('trees.tif'); % indexed + map

y  = rgb2gray(a);                % RGB -> gray
g1 = ind2gray(c, cmap);          % indexed -> gray
[i2, map2] = gray2ind(b, 16);    % gray -> indexed (16 levels)
r1 = ind2rgb(c, cmap);           % indexed -> RGB
[i3, map3] = rgb2ind(a, 256);    % RGB -> indexed (256 colours)
g3 = cat(3, b, b, b);            % gray -> 3 layers (no gray2rgb function)

figure;
subplot(2,3,1); imshow(c, cmap);  title('Indexed');    % subplot(rows, cols, position)
subplot(2,3,2); imshow(g1);       title('ind2gray');
subplot(2,3,3); imshow(i2, map2); title('gray2ind');
subplot(2,3,4); imshow(r1);       title('ind2rgb');
subplot(2,3,5); imshow(i3, map3); title('rgb2ind');
subplot(2,3,6); imshow(g3);       title('cat(3,b,b,b)');


%% 3. AVERAGE FILTER
clc; clear; close all;

I = imread('cameraman.tif');
H = fspecial('average', [3 3]);              % 3x3 kernel, each value 1/9
disp(H);                                     % print the kernel
J = imfilter(I, H, 'replicate');             % average of neighbours (replicate = copy border)

gaussian    = imnoise(I, 'gaussian', 0, 0.01);   % add grainy noise (mean 0, var 0.01)
salt_pepper = imnoise(I, 'salt & pepper', 0.05); % add white/black dots (5%)

k = imfilter(gaussian, H, 'replicate');      % OK for Gaussian noise
l = imfilter(salt_pepper, H, 'replicate');   % bad for S&P (dots become smudges)

figure;
subplot(3,2,1); imshow(I);           title('Original');
subplot(3,2,2); imshow(J);           title('Average filter');
subplot(3,2,3); imshow(gaussian);    title('Gaussian noise');
subplot(3,2,4); imshow(k);           title('Gaussian -> average');
subplot(3,2,5); imshow(salt_pepper); title('S&P noise');
subplot(3,2,6); imshow(l);           title('S&P -> average');


%% 4. GAUSSIAN FILTER
clc; clear; close all;

I = imread('cameraman.tif');
gaussian    = imnoise(I, 'gaussian', 0, 0.01);
salt_pepper = imnoise(I, 'salt & pepper', 0.05);

j = imgaussfilt(I, 1);               % weighted average, sigma 1 (bigger = more blur)
k = imgaussfilt(gaussian, 1);
l = imgaussfilt(salt_pepper, 1);

figure;
subplot(2,3,1); imshow(I);           title('Original');
subplot(2,3,2); imshow(gaussian);    title('Gaussian noise');
subplot(2,3,3); imshow(salt_pepper); title('S&P noise');
subplot(2,3,4); imshow(j);           title('Original -> Gaussian');
subplot(2,3,5); imshow(k);           title('Gaussian -> Gaussian');
subplot(2,3,6); imshow(l);           title('S&P -> Gaussian');

kern = fspecial('gaussian', [3 3], 0.5);     % method 2: make Gaussian kernel yourself
gausout = imfilter(I, kern, 'replicate');


%% 5. MEDIAN FILTER
clc; clear; close all;

I = imread('cameraman.tif');
saltpepper = imnoise(I, 'salt & pepper', 0.05);
j = medfilt2(saltpepper, [3 3]);     % middle value of 3x3 -> BEST for S&P

figure;
subplot(1,3,1); imshow(I);          title('Original');
subplot(1,3,2); imshow(saltpepper); title('S&P noise');
subplot(1,3,3); imshow(j);          title('Median filter');


%% 6. CLAHE
clc; clear; close all;

I = imread('cell.tif');
J = adapthisteq(I);              % contrast per small tile (natural look)

figure;
subplot(2,2,1); imshow(I); title('Original');
subplot(2,2,2); imshow(J); title('CLAHE');
subplot(2,2,3); imhist(I); title('Histogram');       % bar chart of gray values 0-255
subplot(2,2,4); imhist(J); title('CLAHE histogram');


%% 7. BRIGHTNESS
clc; clear; close all;

I = imread('cell.tif');
brightImage = imadd(I, 50);      % +50 (max 255) -> histogram moves right
darkImage   = imsubtract(I, 50); % -50 (min 0)   -> histogram moves left

figure;
subplot(1,3,1); imshow(I);           title('Original');
subplot(1,3,2); imshow(brightImage); title('Bright');
subplot(1,3,3); imshow(darkImage);   title('Dark');


%% 8. CONTRAST STRETCHING
clc; clear; close all;

I = imread('cell.tif');
contrastImage = imadjust(I, [0.2 0.8], [0 1]);   % stretch 0.2-0.8 to 0-1

figure;
subplot(2,2,1); imshow(I);             title('Original');
subplot(2,2,2); imshow(contrastImage); title('Stretched');
subplot(2,2,3); imhist(I);             title('Original hist');
subplot(2,2,4); imhist(contrastImage); title('Stretched hist');


%% 9. HISTOGRAM EQUALIZATION + GAMMA
clc; clear; close all;

I = imread('cameraman.tif');
J = histeq(I);                              % auto: spread values over 0-255
K = imadjust(I, [0 0.5], [0 1]);            % manual tuning
L = imadjust(I, [0 0.4], [0 0.8], 0.2);     % gamma < 1 -> brighter
M = imadjust(I, [0 0.4], [0 0.8], 1.2);     % gamma > 1 -> darker

figure;
subplot(5,2,1);  imshow(I); title('Original');
subplot(5,2,2);  imhist(I); title('Hist');
subplot(5,2,3);  imshow(J); title('histeq');
subplot(5,2,4);  imhist(J); title('Hist histeq');
subplot(5,2,5);  imshow(K); title('Manual');
subplot(5,2,6);  imhist(K); title('Hist manual');
subplot(5,2,7);  imshow(L); title('Gamma 0.2');
subplot(5,2,8);  imhist(L); title('Hist gamma 0.2');
subplot(5,2,9);  imshow(M); title('Gamma 1.2');
subplot(5,2,10); imhist(M); title('Hist gamma 1.2');


%% 10. im2double / im2uint8 + SAVE
clc; clear; close all;

CamIm   = imread('cameraman.tif');   % uint8, 0-255
info    = imfinfo('cameraman.tif')
cDouble = im2double(CamIm);          % double, 0-1 (divides by 255)
cInt    = im2uint8(cDouble);         % uint8, 0-255 (multiplies by 255)
imwrite(cInt, 'graymodified.png');   % save image to a file
isequal(CamIm, cInt)                 % 1 = same, 0 = different


%% 11. CHANGE ONE PIXEL
clc; clear; close all;

I = imread('autumn.tif');
[Iindexed, K] = rgb2ind(I, 256);     % RGB -> indexed
Igrayscale = rgb2gray(I);            % RGB -> gray

disp(Igrayscale(25, 50));            % read pixel at row 25, column 50
IGrayModified = Igrayscale;          % copy
IGrayModified(25, 50) = 255;         % change pixel to 255 = white (0 = black)

figure;
subplot(2,2,1); imshow(I);             title('Original');
subplot(2,2,2); imshow(Iindexed, K);   title('Indexed');
subplot(2,2,3); imshow(Igrayscale);    title('Gray');
subplot(2,2,4); imshow(IGrayModified); title('Gray modified');
impixelinfo;


%% 12. FOLDER + LOOP
clc; clear; close all;

folder   = 'E:\Images';              % change to your folder
filename = 'nature.jpg';
p = fullfile(folder, filename);      % join folder + file name (adds \)
disp(p);

images = dir(fullfile(folder, '*.jpeg'));        % list all .jpeg files
fprintf('Images found: %d\n', length(images));   % %d = number, \n = new line

for k = 1:length(images)             % repeat for each image
    img = imread(fullfile(folder, images(k).name));
    figure; imshow(img);
    title(images(k).name, 'Interpreter', 'none');  % 'none' = show _ correctly
    pause(1);                        % wait 1 second
end


%% 13. RGB -> BINARY, INDEXED, GRAY, COLORMAP
clc; clear; close all;

I = imread('peppers.png');
disp(size(I));                       % 384 512 3 (3 = RGB)
disp(class(I));                      % uint8

IBinary = im2bw(I, 0.5);             % binary: > 0.5 white, else black
[B, Kmap] = rgb2ind(I, 256);         % indexed
IGray = rgb2gray(I);                 % gray
newRGB  = ind2rgb(IGray, jet(256));    % false colour: jet
newRGB2 = ind2rgb(IGray, spring(256)); % false colour: spring

figure;
subplot(2,3,1); imshow(I);       title('RGB');
subplot(2,3,2); imshow(IBinary); title('Binary');
subplot(2,3,3); imshow(B, Kmap); title('Indexed');
subplot(2,3,4); imshow(IGray);   title('Gray');
subplot(2,3,5); imshow(newRGB);  title('Jet');
subplot(2,3,6); imshow(newRGB2); title('Spring');


%% 14. imagesc + AXIS
clc; clear; close all;

I = rgb2gray(imread('peppers.png'));
figure;
imagesc(I);          % show with auto scaling (min to max)
axis image;          % keep correct shape
axis off;            % hide axis lines and numbers
colormap(gray);      % gray colours
colorbar;            % scale bar: colour = value
title('imagesc');


%% 15. SUBPLOT + SAVE
clc; clear; close all;

I = imread('peppers.png');
IGray = rgb2gray(I);
imwrite(IGray, 'peppersGrayscale.png');

A = imread('flowers.png');           % if missing, use 'onion.png'
Agray = rgb2gray(A);
imwrite(Agray, 'flowersGrayscale.png');

figure;
subplot(2,2,1); imshow(I);     title('Peppers');
subplot(2,2,2); imshow(IGray); title('Peppers gray');
subplot(2,2,3); imshow(A);     title('Flowers');
subplot(2,2,4); imshow(Agray); title('Flowers gray');


%% 16. BIT-PLANE SLICING
clc; clear; close all;

I  = imread('cameraman.tif');
cd = double(I);                      % double() NOT im2double() - need 0-255

c0 = mod(cd, 2);                     % bit 0 (LSB): remainder by 2
c1 = mod(floor(cd/2), 2);            % bit 1: floor = round down
c2 = mod(floor(cd/4), 2);            % bit 2
c3 = mod(floor(cd/8), 2);            % bit 3
c4 = mod(floor(cd/16), 2);           % bit 4
c5 = mod(floor(cd/32), 2);           % bit 5
c6 = mod(floor(cd/64), 2);           % bit 6
c7 = mod(floor(cd/128), 2);          % bit 7 (MSB): main shape

figure;
subplot(3,3,1); imshow(I);  title('Original');
subplot(3,3,2); imshow(c0); title('Bit 0');
subplot(3,3,3); imshow(c1); title('Bit 1');
subplot(3,3,4); imshow(c2); title('Bit 2');
subplot(3,3,5); imshow(c3); title('Bit 3');
subplot(3,3,6); imshow(c4); title('Bit 4');
subplot(3,3,7); imshow(c5); title('Bit 5');
subplot(3,3,8); imshow(c6); title('Bit 6');
subplot(3,3,9); imshow(c7); title('Bit 7');

R = uint8(c0 + c1*2 + c2*4 + c3*8 + c4*16 + c5*32 + c6*64 + c7*128);  % rebuild
isequal(I, R)                        % 1 = exact match
