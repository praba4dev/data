%% =====================================================================
%  DIP PRACTICAL - FINAL ICA FILE (whole syllabus, lessons 1 to 7)
%  Click inside a section, press Ctrl + Enter to run only that section.
%  % = comment.   ; = do not print the result.
%  =====================================================================


%% 0. EXAM SETUP - make your answer folder (Reg. number)
clc; clear; close all;
outFolder = fullfile(pwd, '2020ICTS21');      % change YourRegNo to your registration number
if ~exist(outFolder, 'dir')                  % if folder does not exist...
    mkdir(outFolder);                        % ...make it
end
% Save an image:   imwrite(img, fullfile(outFolder, 'name.png'));
% Save a figure:   saveas(gcf, fullfile(outFolder, 'name.png'));   gcf = current figure


%% L1. MATLAB BASICS (Exercise 01)
clc; clear; close all;

x = 10                          % create and show x
v = [1 2 3 4 5];                 % row vector
disp(v);
M = [1 2 3; 4 5 6; 7 8 9]       % 3x3 matrix (; = new row)
pi_approx = 3.1415;
disp(['Pi approx = ' num2str(pi_approx)])   % show with a message
a = 7; b = 3; sum_ab = a + b    % sum

M(2,3)                          % row 2, column 3
M(1,:)                          % first row
M(:,2)                          % second column
B = [1 2; 3 4];  B(1,:) = [5 6]           % replace first row
A = [1 2 3; 4 5 6; 7 8 9];  A(:,2) = [10; 11; 12]   % replace second column

save('basicwork')               % save workspace to basicwork.mat
clear x                         % remove only x
load('basicwork')               % load it back
whos                            % names, size, type
size(M)                         % dimensions
M'                              % transpose
M .* 2                          % element by element
flipud(M)                       % flip up-down
fliplr(M)                       % flip left-right
rot90(M)                        % rotate 90 degrees
reshape(M, 1, 9)                % change shape to 1x9
zeros(2,3)                      % matrix of zeros
clear; clc;                     % clear workspace and Command Window


%% L2. READ, SHOW, INFO, PIXEL INFO (Exercise 02)
clc; clear; close all;

A = imread('cameraman.tif');            % grayscale
figure; imshow(A); title('Grayscale Image');

B = imread('peppers.png');              % RGB
figure; imshow(B); title('Original RGB Image');

C = rgb2gray(B);                        % RGB -> gray
figure; imshow(C); title('Converted Gray');

[D, map] = imread('trees.tif');         % indexed + colour map
figure; imshow(D, map); title('Indexed with map');

E = ind2rgb(D, map);                    % indexed -> RGB
figure; imshow(E); title('Indexed to RGB');

[F, Fmap] = rgb2ind(B, 256);            % RGB -> indexed (256 colours)
figure; imshow(F, Fmap); title('RGB to Indexed');

H = imread('coins.png');
figure; h = imshow(H); title('Coins'); impixelinfo(h);   % hover: X = column, Y = row

info = imfinfo('cameraman.tif')         % Width, Height, BitDepth, Format
class(A)                                % data type -> uint8
whos A                                  % size + type


%% L2. ALL CONVERSIONS
clc; clear; close all;

RGB = imread('peppers.png');
G = imread('cameraman.tif');
[X, map] = imread('trees.tif');

g1 = rgb2gray(RGB);              % RGB -> gray
[i1, m1] = rgb2ind(RGB, 4);      % RGB -> indexed (4 colours)
[i2, m2] = gray2ind(G, 16);      % gray -> indexed (16 levels)
r1 = ind2rgb(X, map);            % indexed -> RGB
g2 = ind2gray(X, map);           % indexed -> gray
r2 = cat(3, G, G, G);            % gray -> RGB shape (still looks gray)
bw = im2bw(RGB, 0.5);            % RGB -> binary (threshold 0.5)

figure;
subplot(2,4,1); imshow(RGB);    title('RGB');      % subplot(rows, cols, position)
subplot(2,4,2); imshow(g1);     title('rgb2gray');
subplot(2,4,3); imshow(i1, m1); title('rgb2ind 4');
subplot(2,4,4); imshow(i2, m2); title('gray2ind');
subplot(2,4,5); imshow(r1);     title('ind2rgb');
subplot(2,4,6); imshow(g2);     title('ind2gray');
subplot(2,4,7); imshow(r2);     title('cat(3,G,G,G)');
subplot(2,4,8); imshow(bw);     title('im2bw 0.5');


%% L3. DATA TYPES: double vs im2double
clc; clear; close all;

a = 0.5;
uint8(a)        % 1    (just rounds)
im2uint8(a)     % 128  (x255 then rounds)
double(a)       % 0.5
im2double(a)    % 0.5  (already double, no change)
a = uint8(0.8)  % 1
double(a)       % 1
im2double(a)    % 0.0039 (divides by 255)

I = imread('cameraman.tif');   % uint8 0-255
D = double(I);                 % double, still 0-255
N = im2double(I);              % double, 0-1

figure;
subplot(2,2,1); imshow(D);          title('double - mostly white');
subplot(2,2,2); imshow(D, [0 255]); title('double + range');
subplot(2,2,3); imshow(N);          title('im2double');
subplot(2,2,4); imshow(D/255);      title('D/255 = same as N');

U = im2uint8(N);                       % back to uint8
imwrite(U, 'graymodified.png');        % save
isequal(I, U)                          % 1 = same


%% L3. BIT-PLANE SLICING (gray image)
clc; clear; close all;

I  = imread('cameraman.tif');
dec2bin(150, 8)                  % '10010110' -> 128+16+4+2 = 150
cd = double(I);                  % MUST be double() (0-255), not im2double

c0 = mod(cd, 2);                 % bit 0 LSB (weight 1)
c1 = mod(floor(cd/2), 2);        % bit 1 (2)    floor = round down
c2 = mod(floor(cd/4), 2);        % bit 2 (4)
c3 = mod(floor(cd/8), 2);        % bit 3 (8)
c4 = mod(floor(cd/16), 2);       % bit 4 (16)
c5 = mod(floor(cd/32), 2);       % bit 5 (32)
c6 = mod(floor(cd/64), 2);       % bit 6 (64)
c7 = mod(floor(cd/128), 2);      % bit 7 MSB (128) - main shape

figure;
subplot(3,3,1); imshow(I);  title('Original');
subplot(3,3,2); imshow(c0); title('Bit 0, w=1');
subplot(3,3,3); imshow(c1); title('Bit 1, w=2');
subplot(3,3,4); imshow(c2); title('Bit 2, w=4');
subplot(3,3,5); imshow(c3); title('Bit 3, w=8');
subplot(3,3,6); imshow(c4); title('Bit 4, w=16');
subplot(3,3,7); imshow(c5); title('Bit 5, w=32');
subplot(3,3,8); imshow(c6); title('Bit 6, w=64');
subplot(3,3,9); imshow(c7); title('Bit 7, w=128');

cc = 2*(2*(2*(2*(2*(2*(2*c7+c6)+c5)+c4)+c3)+c2)+c1)+c0;   % lecturer's rebuild formula
cc = uint8(cc);                                          % same as c0+2*c1+4*c2+...+128*c7
A567 = uint8(32*c5 + 64*c6 + 128*c7);                    % only bits 5,6,7

figure;
subplot(1,3,1); imshow(I);    title('Original');
subplot(1,3,2); imshow(cc);   title('Reconstructed');
subplot(1,3,3); imshow(A567); title('Bits 5,6,7 only');
isequal(I, cc)                   % 1 = exact


%% L3. BIT PLANES OF PEPPERS IN 4x4 SUBPLOT (Exercise 03)
clc; clear; close all;

G  = rgb2gray(imread('peppers.png'));   % bit planes need gray
cd = double(G);
R  = zeros(size(cd));                   % for rebuilding

figure;
for k = 0:7                             % k = bit number
    p = mod(floor(cd / 2^k), 2);        % bit plane k
    subplot(4,4,k+1); imshow(p);
    title(['Bit plane ' num2str(k)]);   % num2str = number -> text
    R = R + p * 2^k;                    % add plane x weight
end
subplot(4,4,9);  imshow(G);         title('Gray original');
subplot(4,4,10); imshow(uint8(R));  title('Reconstructed');


%% L3/L4. CHANGE ONE PIXEL (gray) - autumn.tif
clc; clear; close all;

I = imread('autumn.tif');
[Ind, map] = rgb2ind(I, 256);    % indexed
Gr = rgb2gray(I);                % gray
disp(Gr(25,50));                 % pixel at row 25, column 50
Gm = Gr;                         % copy
Gm(25,50) = 255;                 % 255 = WHITE (0 = black)

figure;
subplot(2,2,1); imshow(I);        title('Original');
subplot(2,2,2); imshow(Ind, map); title('Indexed');
subplot(2,2,3); imshow(Gr);       title('Gray');
subplot(2,2,4); imshow(Gm);       title('Gray modified');


%% L4. RGB PIXELS AND CHANNELS - onion.png
clc; clear; close all;

D = imread('onion.png');
D(32,50,:)                       % all 3 colours (R,G,B) of one pixel
D(25,50,1)                       % red value only (1=R, 2=G, 3=B)
D(25,50,:) = [255 0 240];        % change the colour of one pixel
D(25,50,:)                       % check
figure; imshow(D); title('Changed pixel');

Dred   = D(:,:,1);               % red channel (a gray image)
Dgreen = D(:,:,2);               % green channel
Dblue  = D(:,:,3);               % blue channel
rgbImage = cat(3, Dred, Dgreen, Dblue);   % join channels back = RGB

figure;
subplot(1,4,1); imshow(Dred);     title('Red');
subplot(1,4,2); imshow(Dgreen);   title('Green');
subplot(1,4,3); imshow(Dblue);    title('Blue');
subplot(1,4,4); imshow(rgbImage); title('Combined');


%% L4. COLORMAP, imagesc, AXIS
clc; clear; close all;

I = imread('cameraman.tif');
J1 = ind2rgb(I, jet(256));       % gray -> false colour (jet)
J2 = ind2rgb(I, spring(256));    % gray -> false colour (spring)

figure;
subplot(1,3,1); imshow(J1); title('Jet');
subplot(1,3,2); imshow(J2); title('Spring');
subplot(1,3,3);
imagesc(I);                      % auto-scaled display
axis image;                      % keep square pixels
axis off;                        % hide axis lines/numbers
colormap(gca, gray);             % gca = this axes only
colorbar;                        % scale bar
title('imagesc');

B = [0 50 100; 150 200 255];
figure;
subplot(1,3,1); imshow(B);         title('imshow(B) - white');
subplot(1,3,2); imshow(B,[0 255]); title('imshow(B,[0 255])');
subplot(1,3,3); imagesc(B); colormap(gca,gray); title('imagesc(B)');
saveas(gcf, 'display_comparison.png');   % save whole figure


%% L4. IMAGE RESIZING (imresize + interpolation)
clc; clear; close all;

I = imread('cameraman.tif');                 % 256x256
H  = imresize(I, 0.5);                       % half: 128x128 (1/4 of pixels)
S  = imresize(I, [100 150]);                 % exact rows x cols
N2 = imresize(I, 2, 'nearest');              % copy nearest pixel - fast, blocky
L2 = imresize(I, 2, 'bilinear');             % 4 neighbours - smoother
C2 = imresize(I, 2, 'bicubic');              % 4x4 neighbours - smoothest (DEFAULT)
size(H), size(N2)

figure;
subplot(2,2,1); imshow(I); title('Original 256x256');
subplot(2,2,2); imshow(H); title('Half 128x128');
subplot(2,2,3); imshow(N2(100:200,100:200)); title('Nearest (zoom)');
subplot(2,2,4); imshow(C2(100:200,100:200)); title('Bicubic (zoom)');
% Nearest -> masks/labels.  Bilinear -> normal photos.  Bicubic -> enlarging photos.


%% L4. READ ALL IMAGES IN A FOLDER + PROCESS
clc; clear; close all;

inFolder = 'C:\MyImages';                     % change to your folder
files = dir(fullfile(inFolder, '*.jpeg'));    % list .jpeg files (* = any name)
fprintf('Found %d images\n', length(files));

for k = 1:length(files)
    name = files(k).name;
    img  = imread(fullfile(inFolder, name));  % fullfile joins folder + name
    imshow(img); title(name, 'Interpreter','none');
    pause(1);                                  % wait 1 second
    if size(img,3) == 3                        % RGB?
        g = rgb2gray(img);
    else                                       % already gray
        g = img;
    end
    g = imresize(g, [128 128]);
    [~, base] = fileparts(name);               % 'cat.jpeg' -> 'cat'
    imwrite(g, [base '_gray128.png']);
end


%% L5. POINT OPERATIONS
clc; clear; close all;

I = imread('cameraman.tif');
D = im2double(I);                          % log and gamma need 0-1

bright = imadd(I, 50);                     % s = r + 50 (clips at 255)
dark   = imsubtract(I, 50);                % s = r - 50 (clips at 0)
neg    = imcomplement(I);                  % s = 255 - r
cs1    = imadjust(I, [0.2 0.8], [0 1]);    % contrast stretch (you choose limits)
cs2    = imadjust(I, stretchlim(I), []);   % contrast stretch (auto limits)
logI   = (1/log(2)) * log(1 + D);          % log: brightens dark parts
gB     = D .^ 0.5;                         % gamma < 1 -> brighter
gD     = D .^ 2;                           % gamma > 1 -> darker
gB2    = imadjust(I, [], [], 0.5);         % same gamma, short way

figure;
subplot(3,3,1); imshow(I);      title('Original');
subplot(3,3,2); imshow(bright); title('Bright +50');
subplot(3,3,3); imshow(dark);   title('Dark -50');
subplot(3,3,4); imshow(neg);    title('Negative');
subplot(3,3,5); imshow(cs1);    title('Stretch [0.2 0.8]');
subplot(3,3,6); imshow(cs2);    title('Stretch stretchlim');
subplot(3,3,7); imshow(logI);   title('Log');
subplot(3,3,8); imshow(gB);     title('Gamma 0.5');
subplot(3,3,9); imshow(gD);     title('Gamma 2');


%% L6. HISTOGRAM, EQUALIZATION, CLAHE, MANUAL TUNING
clc; clear; close all;

I = imread('cameraman.tif');        % must be gray for imhist
J = histeq(I);                      % global equalization
C = adapthisteq(I);                 % CLAHE: local, limits noise
K = imadjust(I, [0 0.4], [0 0.8], 0.2);   % manual, gamma 0.2 -> brighter
L = imadjust(I, [0 0.4], [0 0.8], 1.2);   % manual, gamma 1.2 -> darker

figure;
subplot(5,2,1);  imshow(I); title('Original');   subplot(5,2,2);  imhist(I); title('Hist');
subplot(5,2,3);  imshow(J); title('histeq');     subplot(5,2,4);  imhist(J); title('Hist histeq');
subplot(5,2,5);  imshow(C); title('CLAHE');      subplot(5,2,6);  imhist(C); title('Hist CLAHE');
subplot(5,2,7);  imshow(K); title('Gamma 0.2');  subplot(5,2,8);  imhist(K); title('Hist g0.2');
subplot(5,2,9);  imshow(L); title('Gamma 1.2');  subplot(5,2,10); imhist(L); title('Hist g1.2');
% Hist on left = dark.  On right = bright.  Narrow = low contrast.  Wide = high contrast.

figure; imshowpair(I, J, 'montage'); title('Original | histeq');   % 2 images side by side


%% L7. NOISE + AVERAGE / GAUSSIAN / MEDIAN FILTERS
clc; clear; close all;

I = imread('cameraman.tif');
G = imnoise(I, 'gaussian', 0, 0.01);       % Gaussian noise: mean 0, variance 0.01
S = imnoise(I, 'salt & pepper', 0.05);     % S&P noise: 5% white/black dots

Hm = fspecial('average', [3 3]);           % 3x3 mean kernel (all 1/9)
disp(Hm)
A3 = imfilter(S, Hm, 'replicate');         % average filter (replicate = copy border)
A7 = imfilter(S, fspecial('average',[7 7]), 'replicate');   % bigger = more blur

G1 = imgaussfilt(G, 1);                    % Gaussian filter, sigma 1
G3 = imgaussfilt(G, 3);                    % sigma 3 = more blur
Hg = fspecial('gaussian', [3 3], 0.5);     % method 2: make Gaussian kernel
Gk = imfilter(G, Hg, 'replicate');

M3 = medfilt2(S, [3 3]);                   % median = middle value -> BEST for S&P
M5 = medfilt2(S, [5 5]);                   % bigger window removes more noise

figure;
subplot(3,3,1); imshow(I);  title('Original');
subplot(3,3,2); imshow(G);  title('Gaussian noise');
subplot(3,3,3); imshow(S);  title('S&P noise');
subplot(3,3,4); imshow(A3); title('Mean 3x3');
subplot(3,3,5); imshow(A7); title('Mean 7x7');
subplot(3,3,6); imshow(G1); title('Gauss sigma 1');
subplot(3,3,7); imshow(G3); title('Gauss sigma 3');
subplot(3,3,8); imshow(M3); title('Median 3x3');
subplot(3,3,9); imshow(M5); title('Median 5x5');

figure; montage({S, A3, imgaussfilt(S,1), M3}, 'Size', [2 2]);   % many images in a grid
title('Noisy | Mean | Gaussian | Median');


%% L7. SHARPENING
clc; clear; close all;

I = imread('cameraman.tif');
J = imsharpen(I);                                % default sharpening
K = imsharpen(I, 'Radius', 2, 'Amount', 1.5);    % Radius = detail size, Amount = strength
figure; montage({I, J, K}, 'Size', [1 3]);
title('Original | Default | Stronger');


%% L7. FILTERING AN RGB IMAGE
clc; clear; close all;

I = imread('peppers.png');
Gf = imgaussfilt(I, 2);                 % imgaussfilt / imfilter work on RGB directly
R  = medfilt2(I(:,:,1), [3 3]);         % medfilt2 works on ONE channel only
Gc = medfilt2(I(:,:,2), [3 3]);
Bc = medfilt2(I(:,:,3), [3 3]);
J  = cat(3, R, Gc, Bc);                 % join filtered channels
figure; montage({I, Gf, J}, 'Size', [1 3]);
title('Original | Gaussian | Median per channel');


%% L7. THRESHOLDING + FILTER BEFORE THRESHOLD
clc; clear; close all;

I = imread('coins.png');
N = imnoise(I, 'salt & pepper', 0.05);
J = medfilt2(N, [3 3]);                 % remove noise first
BW1 = imbinarize(N);                    % auto threshold (Otsu)
BW2 = imbinarize(J);
T80 = I > 80;                           % simple threshold at 80 (uint8 scale)
figure;
subplot(1,3,1); imshow(BW1); title('No filtering');
subplot(1,3,2); imshow(BW2); title('After median');
subplot(1,3,3); imshow(T80); title('I > 80');


%% IN-CLASS ASSIGNMENT 02 - CANCER CELL (full answer)
clc; clear; close all;

% (a) read and show
if exist('cancerCell.png', 'file')
    Image1 = imread('cancerCell.png');
else
    Image1 = imread('peppers.png');      % any RGB image if cancerCell.png is missing
end
figure; imshow(Image1); title('original\_Image');   % \_ shows an underscore

% (b) grayscale
gray_Image = rgb2gray(Image1);
figure; imshow(gray_Image); title('gray\_Image');

% (c) both in one figure
figure;
subplot(1,2,1); imshow(Image1);     title('original\_Image');
subplot(1,2,2); imshow(gray_Image); title('gray\_Image');

% (d) reduce resolution by half
half_Image = imresize(gray_Image, 0.5);
figure; imshow(half_Image); title('Half resolution');
disp(size(gray_Image)); disp(size(half_Image));   % rows and cols are halved

% (e) histogram
figure; imhist(gray_Image); title('Histogram of gray\_Image');

% (f) equalize + its histogram
eq_Image = histeq(gray_Image);
figure;
subplot(1,2,1); imshow(eq_Image); title('Equalized image');
subplot(1,2,2); imhist(eq_Image); title('Equalized histogram');

% (g) histogram sliding: add 0.2
D = im2double(gray_Image);            % 0-1 scale, so adding 0.2 makes sense
bright_Image = D + 0.2;               % brighter (values > 1 show as white)
bright_Image = min(bright_Image, 1);  % clip at 1

figure;                               % (g-II) original + its histogram
subplot(1,2,1); imshow(D);  title('Original');
subplot(1,2,2); imhist(D);  title('Original histogram');

figure;                               % (g-III) modified + its histogram
subplot(1,2,1); imshow(bright_Image); title('Brightened (+0.2)');
subplot(1,2,2); imhist(bright_Image); title('Brightened histogram (moved right)');

% (h) simple thresholding at 80 (segmentation)
seg_Image = gray_Image > 80;          % pixel > 80 -> white (1), else black (0)
% if the cells are DARK and you want them white, use:  gray_Image < 80
figure;
subplot(1,2,1); imshow(gray_Image); title('Original gray');
subplot(1,2,2); imshow(seg_Image);  title('Segmented (T = 80)');

% save results in your folder
outFolder = fullfile(pwd, 'YourRegNo');
if ~exist(outFolder, 'dir'), mkdir(outFolder); end
imwrite(seg_Image, fullfile(outFolder, 'segmented.png'));
saveas(gcf, fullfile(outFolder, 'segmentation_figure.png'));



%% TICT4223(P) - In-class Assignment 01 - MATLAB Answers

clear;
clc;
close all;

% Create a folder for all saved results.
answerFolder = fullfile(pwd, 'Assignment01_Answers');
if ~exist(answerFolder, 'dir')
    mkdir(answerFolder);
end

%% Question 1 - Reading images and examining image properties
rgbImage = imread('peppers.png');
grayImage = imread('cameraman.tif');
[indexedImage, map] = imread('trees.tif');

% Question 1(a) - Display each image in a separate figure.
figure('Name', 'Question 1(a) - RGB');
imshow(rgbImage); title('RGB Image - Peppers');
figure('Name', 'Question 1(a) - Grayscale');
imshow(grayImage); title('Grayscale Image - Cameraman');
figure('Name', 'Question 1(a) - Indexed');
imshow(indexedImage, map); title('Indexed Image - Trees');

% Question 1(b) - Inspect metadata and display the requested fields.
fileNames = {'peppers.png', 'cameraman.tif', 'trees.tif'};
for k = 1:numel(fileNames)
    info = imfinfo(fileNames{k});
    info = info(1); % First image if the file has multiple frames.
    fprintf('\nQuestion 1(b): %s\n', fileNames{k});
    fprintf('Width: %d, Height: %d\n', info.Width, info.Height);
    fprintf('Format: %s, Colour type: %s, Bit depth: %d\n', ...
        info.Format, info.ColorType, info.BitDepth);
end

% Question 1(c) - Dimensions and data types.
disp('Question 1(c) - Image dimensions:');
disp(size(rgbImage));
disp(size(grayImage));
disp(size(indexedImage));
whos rgbImage grayImage indexedImage map

% Question 1(d) - Interactive pixel information and three selected pixels.
figure('Name', 'Question 1(d) - Pixel Information');
h = imshow(grayImage);
title('Move the Pointer over the Image to Inspect Pixels');
impixelinfo(h);
% Three example selections, specified as [row column].
% Change these coordinates to record other pixels of your choice.
selectedPixels = [25 50; 100 100; 150 200];
for k = 1:size(selectedPixels, 1)
    row = selectedPixels(k, 1);
    col = selectedPixels(k, 2);
    fprintf('Question 1(d): row %d, column %d, intensity %d\n', ...
        row, col, grayImage(row, col));
end
% The interactive display uses x = column and y = row.

% Question 1(e) - Indexed image with and without its colormap.
figure('Name', 'Question 1(e) - Colormap Comparison');
subplot(1,2,1); imshow(indexedImage); title('Without Colormap');
subplot(1,2,2); imshow(indexedImage, map); title('With Colormap');
% Without the map, indices are treated as intensities rather than colours.

%% Question 2 - Image conversions
rgbImage = imread('peppers.png');
[indexedImage, map] = imread('trees.tif');

% Question 2(a) - RGB to grayscale and indexed formats.
grayPeppers = rgb2gray(rgbImage);
[index256, map256] = rgb2ind(rgbImage, 256);
[index4, map4] = rgb2ind(rgbImage, 4);

% Question 2(b) - Four conversions in a 2-by-2 subplot.
figure('Name', 'Question 2(b) - Image Conversions');
subplot(2,2,1); imshow(rgbImage); title('Original RGB');
subplot(2,2,2); imshow(grayPeppers); title('Grayscale');
subplot(2,2,3); imshow(index256, map256); title('Indexed - Up to 256 Colours');
subplot(2,2,4); imshow(index4, map4); title('Indexed - Up to 4 Colours');

% Question 2(c) - Indexed to RGB and grayscale using the associated map.
treesRGB = ind2rgb(indexedImage, map);
treesGray = ind2gray(indexedImage, map);
figure('Name', 'Question 2(c) - Indexed Image Conversions');
subplot(1,3,1); imshow(indexedImage, map); title('Original Indexed');
subplot(1,3,2); imshow(treesRGB); title('Converted RGB');
subplot(1,3,3); imshow(treesGray); title('Converted Grayscale');

% Question 2(d) - Copy grayscale into three RGB channels.
grayAsRGB = cat(3, grayPeppers, grayPeppers, grayPeppers);
figure('Name', 'Question 2(d) - Grayscale as RGB');
imshow(grayAsRGB); title('Three Channels with Equal Values');
disp('Question 2(d) - Dimensions of three-channel image:');
disp(size(grayAsRGB));
% R = G = B, so the image still looks grayscale. Colours are not recovered.

% Question 2(e) - Normalize, then threshold at 0.5.
normalizedPeppers = im2double(grayPeppers);
binaryPeppers = normalizedPeppers > 0.5;
figure('Name', 'Question 2(e) - Binary Conversion');
subplot(1,2,1); imshow(grayPeppers); title('Grayscale');
subplot(1,2,2); imshow(binaryPeppers); title('Binary - Threshold 0.5');

%% Question 3 - Data types and intensity ranges
I = imread('cameraman.tif');

% Question 3(a) - Convert and report data types and ranges.
D = double(I);
N = im2double(I);
fprintf('\nQuestion 3(a):\n');
fprintf('I: %s, minimum %.8g, maximum %.8g\n', class(I), double(min(I(:))), double(max(I(:))));
fprintf('D: %s, minimum %.8g, maximum %.8g\n', class(D), min(D(:)), max(D(:)));
fprintf('N: %s, minimum %.8g, maximum %.8g\n', class(N), min(N(:)), max(N(:)));

% Question 3(b) - Compare display conventions.
figure('Name', 'Question 3(b) - Data Type Display');
subplot(2,2,1); imshow(I); title('Original uint8');
subplot(2,2,2); imshow(D); title('Double without Scaling');
subplot(2,2,3); imshow(D, [0 255]); title('Double with Range [0 255]');
subplot(2,2,4); imshow(N); title('Normalized Double');
% imshow expects double intensities in [0,1] unless a range is given.
% D has unscaled intensities, so values >= 1 display as white by default.

% Question 3(c) - Manual normalization.
manualNormalized = D / 255;
figure('Name', 'Question 3(c) - Manual Normalization');
imshow(manualNormalized); title('Double Image Divided by 255');
fprintf('Question 3(c): D/255 range = [%.8g, %.8g]\n', ...
    min(manualNormalized(:)), max(manualNormalized(:)));
fprintf('Maximum difference between D/255 and N: %.8g\n', ...
    max(abs(manualNormalized(:) - N(:))));
% These have the same appearance and values, up to floating-point precision.

% Question 3(d) - Convert back, save, and compare.
if ~exist('answerFolder', 'var')
    answerFolder = fullfile(pwd, 'Assignment01_Answers');
end
if ~exist(answerFolder, 'dir'), mkdir(answerFolder); end
backToUint8 = im2uint8(N);
imwrite(backToUint8, fullfile(answerFolder, 'gray_modified.png'));
figure('Name', 'Question 3(d) - Round Trip Conversion');
subplot(1,2,1); imshow(I); title('Original');
subplot(1,2,2); imshow(backToUint8); title('Converted Back to uint8');
fprintf('Question 3(d): Exact match with original = %d\n', isequal(I, backToUint8));

% Question 3(e) - Predictions and verification for a double scalar.
% Predictions: double(a) = 0.5 (double), im2double(a) = 0.5 (double),
% uint8(a) = 1 (uint8), im2uint8(a) = 128 (uint8).
a = 0.5;
b = double(a);
c = im2double(a);
d = uint8(a);
e = im2uint8(a);
fprintf('\nQuestion 3(e):\n');
fprintf('double(a) = %.8g, class = %s\n', b, class(b));
fprintf('im2double(a) = %.8g, class = %s\n', c, class(c));
fprintf('uint8(a) = %d, class = %s\n', d, class(d));
fprintf('im2uint8(a) = %d, class = %s\n', e, class(e));

% Question 3(f) - Predictions and verification for a uint8 scalar.
% uint8 rounds 0.8 to 1. double changes the class without scaling.
% im2double scales uint8 values by 1/255.
% Predictions: a = 1, double(a) = 1, im2double(a) = 1/255.
a = uint8(0.8);
b = double(a);
c = im2double(a);
fprintf('\nQuestion 3(f):\n');
fprintf('a = %d, class = %s\n', a, class(a));
fprintf('double(a) = %.8g, class = %s\n', b, class(b));
fprintf('im2double(a) = %.12g, class = %s\n', c, class(c));

%% Question 4 - Image display, colormaps, and saving
B = [0 50 100; 150 200 255];

% Question 4(a) - Display with separate grayscale colormaps.
comparisonFigure = figure('Name', 'Question 4(a) - Display Comparison');
ax1 = subplot(1,3,1);
imshow(B); title('imshow(B)'); colormap(ax1, gray(256));
ax2 = subplot(1,3,2);
imshow(B, [0 255]); title('imshow(B, [0 255])'); colormap(ax2, gray(256));
ax3 = subplot(1,3,3);
imagesc(B); title('imagesc(B)'); colormap(ax3, gray(256));
% imshow(B) saturates values above 1. The other two displays map 0 to black
% and 255 to white for this particular B, whose extrema are 0 and 255.

% Question 4(b), 4(c), and 4(d) - Colormaps, colorbars, and axis settings.
figure('Name', 'Question 4(b-d) - Colormap Comparison');
ax1 = subplot(1,3,1);
imagesc(B); colormap(ax1, gray(256)); colorbar;
axis image; axis off; title('Gray Colormap');
ax2 = subplot(1,3,2);
imagesc(B); colormap(ax2, jet(256)); colorbar;
axis image; axis off; title('Jet Colormap');
ax3 = subplot(1,3,3);
imagesc(B); colormap(ax3, spring(256)); colorbar;
axis image; axis off; title('Spring Colormap');
% axis image uses equal data-unit lengths and tight image limits.
% axis off hides the axes lines, ticks, and labels.
% Colormaps alter display colours, not the stored values of B.

% Also apply Question 4(d) to the first comparison figure.
figure(comparisonFigure);
for k = 1:3
    subplot(1,3,k); axis image; axis off;
end

% Question 4(e) - Save an image copy, read it again, and display it.
if ~exist('answerFolder', 'var')
    answerFolder = fullfile(pwd, 'Assignment01_Answers');
end
if ~exist(answerFolder, 'dir'), mkdir(answerFolder); end
I = imread('cameraman.tif');
copyPath = fullfile(answerFolder, 'cameraman_copy.png');
imwrite(I, copyPath);
savedCopy = imread(copyPath);
figure('Name', 'Question 4(e) - Saved Image');
imshow(savedCopy); title('Cameraman Copy Read from Disk');

% Question 4(f) - Save the complete subplot figure, including titles.
saveas(comparisonFigure, fullfile(answerFolder, 'display_comparison.png'));
% imwrite saves image pixels; saveas saves a rendered figure.

%% Question 5 - Bit plane extraction and reconstruction
I = imread('cameraman.tif');

% Question 5(a) - Binary value and active bit weights.
binary150 = dec2bin(150, 8);
% dec2bin returns digits in MSB-to-LSB order, corresponding to bits 7 to 0.
weightsMSBtoLSB = [128 64 32 16 8 4 2 1];
activeWeights = weightsMSBtoLSB(binary150 == '1');
fprintf('\nQuestion 5(a): 150 in binary = %s\n', binary150);
disp('Weights of bits containing 1:'); disp(activeWeights);
fprintf('Sum of active weights = %d\n', sum(activeWeights));

% Question 5(b) - Extract all planes without normalizing the intensities.
D = double(I);
p0 = mod(D, 2);
p1 = mod(floor(D / 2), 2);
p2 = mod(floor(D / 4), 2);
p3 = mod(floor(D / 8), 2);
p4 = mod(floor(D / 16), 2);
p5 = mod(floor(D / 32), 2);
p6 = mod(floor(D / 64), 2);
p7 = mod(floor(D / 128), 2);

% Question 5(c) - Original plus eight bit planes in a 3-by-3 subplot.
figure('Name', 'Question 5(c) - All Bit Planes');
subplot(3,3,1); imshow(I); title('Original');
subplot(3,3,2); imshow(p0); title('Bit 0 - Weight 1');
subplot(3,3,3); imshow(p1); title('Bit 1 - Weight 2');
subplot(3,3,4); imshow(p2); title('Bit 2 - Weight 4');
subplot(3,3,5); imshow(p3); title('Bit 3 - Weight 8');
subplot(3,3,6); imshow(p4); title('Bit 4 - Weight 16');
subplot(3,3,7); imshow(p5); title('Bit 5 - Weight 32');
subplot(3,3,8); imshow(p6); title('Bit 6 - Weight 64');
subplot(3,3,9); imshow(p7); title('Bit 7 - Weight 128');

% Question 5(d) - Weighted reconstruction using all eight planes.
reconstructedDouble = p0 + 2*p1 + 4*p2 + 8*p3 + ...
    16*p4 + 32*p5 + 64*p6 + 128*p7;
reconstructed = uint8(reconstructedDouble);
figure('Name', 'Question 5(d) - Complete Reconstruction');
subplot(1,2,1); imshow(I); title('Original');
subplot(1,2,2); imshow(reconstructed); title('All Eight Bit Planes');

% Question 5(e) - Approximation using only bit planes 5, 6, and 7.
approximation = uint8(32*p5 + 64*p6 + 128*p7);
figure('Name', 'Question 5(e) - Approximate Reconstruction');
subplot(1,2,1); imshow(I); title('Original');
subplot(1,2,2); imshow(approximation); title('Only Bit Planes 5, 6, and 7');
% The approximation loses the contributions of the five lower bit planes.

% Question 5(f) - Verify equality of the complete reconstruction.
exactMatch = isequal(I, reconstructed);
fprintf('Question 5(f): Exact reconstruction match = %d\n', exactMatch);
fprintf('Maximum absolute reconstruction error = %.8g\n', ...
    max(abs(double(I(:)) - double(reconstructed(:)))));

%% Question 6 - Read and process a folder of JPEG images
% Opening requirement - Read onion.png.
onionImage = imread('onion.png');
figure('Name', 'Question 6 - Onion');
imshow(onionImage); title('Onion Image');

if ~exist('answerFolder', 'var')
    answerFolder = fullfile(pwd, 'Assignment01_Answers');
end
if ~exist(answerFolder, 'dir'), mkdir(answerFolder); end

% Question 6(a) - Choose the input folder and locate .jpeg files.
% Alternatively, replace uigetdir with a quoted folder path.
inputFolder = uigetdir(pwd, 'Select a folder containing at least three .jpeg images');
if isequal(inputFolder, 0)
    disp('Question 6 skipped because no input folder was selected.');
else
    images = dir(fullfile(inputFolder, '*.jpeg'));
    images = images(~[images.isdir]);
    fprintf('\nQuestion 6(a): Found %d .jpeg images.\n', numel(images));
    disp({images.name}');
    % images contains file metadata, not image pixel arrays.
    if numel(images) < 3
        warning('The assignment requests at least three .jpeg input images.');
    end

    % Question 6(b) and 6(c) - Display, convert, resize, and save each image.
    folderFigure = figure('Name', 'Question 6(b) - Folder Images');
    for k = 1:numel(images)
        imagePath = fullfile(inputFolder, images(k).name);
        img = imread(imagePath);

        % Question 6(b) - Display one image at a time, pausing for one second.
        figure(folderFigure);
        imshow(img);
        title(images(k).name, 'Interpreter', 'none');
        drawnow;
        pause(1);

        % Question 6(c) - Convert RGB inputs; retain grayscale inputs.
        if size(img, 3) == 3
            grayInput = rgb2gray(img);
        else
            grayInput = img;
        end
        resizedImage = imresize(grayInput, [128 128]);
        [~, baseName, ~] = fileparts(images(k).name);
        outputName = sprintf('Q6_%03d_%s_gray128.png', k, baseName);
        imwrite(resizedImage, fullfile(answerFolder, outputName));
        fprintf('Saved: %s\n', outputName);
    end
end

fprintf('\nSaved outputs are in: %s\n', answerFolder);

