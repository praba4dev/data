%% DIGITAL IMAGE PROCESSING - CORRECTED (friend's file)
% Click inside a section, press Ctrl + Enter to run it.
% % = comment.   ; = do not print the result.


%% PART 1: MATLAB BASICS
clc; clear; close all;

x = 10                  % no ; -> prints x
x = 10;                 % with ; -> no print
v = [1,2,3,4,5]         % row vector
M = [1,2,3;4,5,6;7,8,9] % 3x3 matrix (; = new row)
a = 7, b = 3            % two commands on one line
sum_ab = a + b
M(2,3)                  % row 2, column 3 -> 6
M(1,:)                  % whole row 1


%% PART 2-4: READ, SHOW, PIXEL INFO
clc; clear; close all;

a = imread('coins.png');         % grayscale image
figure; imshow(a); title('Coins');
impixelinfo;                     % hover to see pixel values
imfinfo('coins.png')             % file info

b = imread('trees.tif');         % indexed image WITHOUT map
figure; imshow(b); title('Trees without map (wrong colours)');

[b, bmap] = imread('trees.tif'); % indexed image WITH map
figure; imshow(b, bmap); title('Trees with map');
impixelinfo;


%% PART 5: CONVERTING IMAGE TYPES
clc; clear; close all;

a = imread('peppers.png');       % RGB
b = imread('cameraman.tif');     % gray
[c, cmap] = imread('kids.tif');  % indexed + map

y = rgb2gray(a);                 % RGB -> gray
[z, zmap] = rgb2ind(a, 16);      % RGB -> indexed (16 colours)
zr = ind2rgb(c, cmap);           % indexed -> RGB
[yi, ymap] = gray2ind(b);        % gray -> indexed
g = ind2gray(c, cmap);           % indexed -> gray
r = cat(3, b, b, b);             % gray -> RGB shape (gray2rgb does NOT exist)

figure;
subplot(2,3,1); imshow(c, cmap); title('Indexed (kids)');
subplot(2,3,2); imshow(y);       title('RGB to Gray');
subplot(2,3,3); imshow(z, zmap); title('RGB to Indexed');
subplot(2,3,4); imshow(zr);      title('Indexed to RGB');
subplot(2,3,5); imshow(yi,ymap); title('Gray to Indexed');
subplot(2,3,6); imshow(g);       title('Indexed to Gray');
figure; imshow(r); title('Gray to RGB (cat)');


%% PART 6-7: PRACTICE + SUBPLOT
clc; clear; close all;

A = imread('cameraman.tif');     % gray
B = imread('peppers.png');       % RGB
C = rgb2gray(B);                 % RGB -> gray
[D, map] = imread('trees.tif');  % indexed
E = ind2rgb(D, map);             % indexed -> RGB
[G, gMap] = rgb2ind(B, 256);     % RGB -> indexed

figure;
subplot(2,2,1); imshow(A);      title('Gray');      % subplot(rows, cols, position)
subplot(2,2,2); imshow(B);      title('RGB');
subplot(2,2,3); imshow(C);      title('RGB to gray');
subplot(2,2,4); imshow(D, map); title('Indexed');


%% PART 8: SAVING IMAGES
clc; clear; close all;

I = imread('peppers.png');
IGray = rgb2gray(I);
imwrite(IGray, 'peppersGrayscale.png');   % saves in the Current Folder
% to save in another folder: imwrite(IGray, 'D:\myfolder\peppersGrayscale.png');


%% PART 9: DATA TYPE CONVERSION
clc; clear; close all;

a = 0.5;
b = double(a);          % 0.5 (no change)
c = int16(a);           % 1 (rounds, 16-bit integer)
y = uint8(a);           % 1 (rounds)
z = im2uint8(a);        % 128 (0.5 x 255, rounds)

a = uint8(128);
b = double(a);          % 128 (type only)
c = im2double(a);       % 0.502 (128 / 255)

I = imread('cameraman.tif');
L = double(I);          % double, still 0-255
J = im2double(I);       % double, 0-1
K = im2uint8(J);        % back to uint8, 0-255


%% PART 10: BIT-PLANE SLICING
clc; clear; close all;

I  = imread('cameraman.tif');
CD = double(I);                  % need 0-255, so double() not im2double()
c0 = mod(CD, 2);                 % bit 0 (LSB)
c1 = mod(floor(CD/2), 2);
c2 = mod(floor(CD/4), 2);
c3 = mod(floor(CD/8), 2);
c4 = mod(floor(CD/16), 2);
c5 = mod(floor(CD/32), 2);
c6 = mod(floor(CD/64), 2);
c7 = mod(floor(CD/128), 2);      % bit 7 (MSB)

figure;
subplot(2,4,1); imshow(c7); title('c7 MSB');
subplot(2,4,2); imshow(c6); title('c6');
subplot(2,4,3); imshow(c5); title('c5');
subplot(2,4,4); imshow(c4); title('c4');
subplot(2,4,5); imshow(c3); title('c3');
subplot(2,4,6); imshow(c2); title('c2');
subplot(2,4,7); imshow(c1); title('c1');
subplot(2,4,8); imshow(c0); title('c0 LSB');

cc = 2*(2*(2*(2*(2*(2*(2*c7+c6)+c5)+c4)+c3)+c2)+c1)+c0;   % rebuild (same as sum of bit x weight)
figure; imshow(uint8(cc)); title('Reconstructed');
isequal(uint8(cc), I)            % 1 = exact match


%% EX 1: CAMERAMAN - INFO, DOUBLE, UINT8, SAVE
clc; clear; close all;

k = imread('cameraman.tif');
imfinfo('cameraman.tif')
c = im2double(k);                % 0-1
n = im2uint8(c);                 % 0-255
imwrite(n, 'graymodified.png');  % save


%% EX 2: AUTUMN - INDEXED, GRAY, CHANGE ONE PIXEL
clc; clear; close all;

l = imread('autumn.tif');
[lindex, map] = rgb2ind(l, 256);  % RGB -> indexed
lgray = rgb2gray(l);              % RGB -> gray
disp('Gray pixel value at row 25, column 50:');
disp(lgray(25,50));               % read from the GRAY image (one value)
lgrayModified = lgray;            % copy
lgrayModified(25,50) = 255;       % 255 = white

figure;
subplot(2,2,1); imshow(l);             title('Original');
subplot(2,2,2); imshow(lindex, map);   title('Indexed');
subplot(2,2,3); imshow(lgray);         title('Grayscale');
subplot(2,2,4); imshow(lgrayModified); title('Modified grayscale');


%% EX 3: PEPPERS BIT PLANES (4x4 SUBPLOT)
clc; clear; close all;

I  = imread('peppers.png');
G  = rgb2gray(I);                 % bit planes need a gray image
CD = double(G);
bp = cell(1,8);                   % cell = a box that holds 8 matrices, bp{1}..bp{8}

figure;
for k = 0:7
    bp{k+1} = mod(floor(CD/2^k), 2);          % bit k
    subplot(4,4,k+1); imshow(bp{k+1});
    title(['Bit plane ' num2str(k)]);         % num2str = number -> text
end                                           % <- end was missing

cc = 0;
for k = 0:7
    cc = cc + 2^k * bp{k+1};                  % add bit x weight
end                                           % <- end was missing
subplot(4,4,9); imshow(uint8(cc)); title('Reconstructed');


%% PART 12-13: FILES, FOLDERS, LOOP
clc; clear; close all;

folder   = 'E:\Images';              % change to your folder
filename = 'nature.jpg';
p = fullfile(folder, filename);      % join folder + name (don't call it "path")
disp(p);

images = dir(fullfile(folder, '*.jpeg'));   % list .jpeg files
disp(length(images));                       % how many

for k = 1:length(images)
    img = imread(fullfile(folder, images(k).name));
    imshow(img); title(images(k).name, 'Interpreter', 'none');
    pause(1);                        % wait 1 second
end                                  % <- end was missing


%% PART 14-15: SIZE, CLASS, BINARY, INDEXED, COLORMAPS
clc; clear; close all;

I = imread('peppers.png');
disp(size(I));                       % 384 512 3
disp(class(I));                      % uint8
IBinary = im2bw(I, 0.5);             % binary
[B, Kmap] = rgb2ind(I, 256);         % indexed
IGray = rgb2gray(I);                 % gray

newRGB  = ind2rgb(IGray, jet(256));    % false colour jet (Kmap is wrong here)
newRGB2 = ind2rgb(IGray, spring(256)); % false colour spring

figure;
subplot(2,3,1); imshow(I);       title('RGB');
subplot(2,3,2); imshow(IBinary); title('Binary');
subplot(2,3,3); imshow(B, Kmap); title('Indexed');
subplot(2,3,4); imshow(IGray);   title('Gray');
subplot(2,3,5); imshow(newRGB);  title('Jet');
subplot(2,3,6); imshow(newRGB2); title('Spring');

Gimg = imread('cameraman.tif');
figure; imshow(ind2rgb(Gimg, jet(256))); title('Cameraman jet');
figure; imshow(Gimg, jet(256));          title('Same: imshow with a map');


%% PART 16: IMAGESC, AXIS, COLORMAP, COLORBAR
clc; clear; close all;

I = rgb2gray(imread('peppers.png'));
figure;
imagesc(I);          % auto-scaled display
axis image;          % correct shape
axis off;            % hide axes
colormap(gray);      % gray colours
colorbar;            % scale bar


%% ASSIGNMENT Q1 (a-e)
clc; clear; close all;

answerFolder = fullfile(pwd, 'Assignment_Answers');   % pwd = current folder
if ~exist(answerFolder, 'dir')       % if folder does not exist
    mkdir(answerFolder);             % make it
end                                  % <- end was missing

rgbImage  = imread('peppers.png');
grayImage = imread('cameraman.tif');
[indexedImage, map] = imread('trees.tif');

% Q1(a): each image in its own named window
figure('Name','Q1(a)-RGB');       imshow(rgbImage);          title('RGB');
figure('Name','Q1(a)-Gray');      imshow(grayImage);         title('Grayscale');
figure('Name','Q1(a)-Indexed');   imshow(indexedImage, map); title('Indexed');

% Q1(b): file info
fileNames = {'peppers.png','cameraman.tif','trees.tif'};   % {} = cell list of names
for k = 1:numel(fileNames)                                 % numel = number of items
    info = imfinfo(fileNames{k});
    info = info(1);                                        % trees.tif has 8 images
    fprintf('\nQ1(b): %s\n', fileNames{k});
    fprintf('Width: %d, Height: %d\n', info.Width, info.Height);
    fprintf('Format: %s, Color type: %s, Bit depth: %d\n', ...
        info.Format, info.ColorType, info.BitDepth);
end                                                        % <- end was missing

% Q1(c): size and type
disp(size(rgbImage)); disp(size(grayImage)); disp(size(indexedImage));
whos rgbImage grayImage indexedImage map

% Q1(d): pixel info + 3 pixels
figure('Name','Q1(d)');
h = imshow(grayImage); title('Move pointer to inspect pixels');
impixelinfo(h);
selectedPixels = [25 50; 100 100; 150 200];               % [row col] pairs
for k = 1:size(selectedPixels, 1)                         % size(...,1) = number of rows
    row = selectedPixels(k,1);
    col = selectedPixels(k,2);
    fprintf('Q1(d): row %d, column %d, intensity %d\n', row, col, grayImage(row,col));
end                                                       % <- end was missing

% Q1(e): without vs with map
figure('Name','Q1(e)');
subplot(1,2,1); imshow(indexedImage);      title('Without colormap');
subplot(1,2,2); imshow(indexedImage, map); title('With colormap');


%% ASSIGNMENT Q2 (a-e)
clc; clear; close all;

rgbImage = imread('peppers.png');
[indexedImage, map] = imread('trees.tif');

grayPeppers = rgb2gray(rgbImage);                  % (a)
[ind256, map256] = rgb2ind(rgbImage, 256);
[ind4, map4]     = rgb2ind(rgbImage, 4);

figure('Name','Q2(b)');                            % (b)
subplot(2,2,1); imshow(rgbImage);      title('Original RGB');
subplot(2,2,2); imshow(grayPeppers);   title('Grayscale');
subplot(2,2,3); imshow(ind256,map256); title('Indexed 256');
subplot(2,2,4); imshow(ind4,map4);     title('Indexed 4');

treesRGB  = ind2rgb(indexedImage, map);            % (c)
treesGray = ind2gray(indexedImage, map);
figure('Name','Q2(c)');
subplot(1,3,1); imshow(indexedImage,map); title('Original indexed');
subplot(1,3,2); imshow(treesRGB);         title('To RGB');
subplot(1,3,3); imshow(treesGray);        title('To gray');

grayAsRGB = cat(3, grayPeppers, grayPeppers, grayPeppers);   % (d) 3 equal layers
figure('Name','Q2(d)'); imshow(grayAsRGB); title('Gray as 3-channel');

binaryPeppers = im2double(grayPeppers) > 0.5;      % (e) normalize, then threshold
figure('Name','Q2(e)');
subplot(1,2,1); imshow(grayPeppers);   title('Gray');
subplot(1,2,2); imshow(binaryPeppers); title('Binary 0.5');


%% ASSIGNMENT Q3 (a-f)
clc; clear; close all;

answerFolder = fullfile(pwd, 'Assignment_Answers');
if ~exist(answerFolder, 'dir'), mkdir(answerFolder); end

I = imread('cameraman.tif');
D = double(I);                   % 0-255
N = im2double(I);                % 0-1

% (a) %.8g = number with up to 8 digits
fprintf('I: %s, min %.8g, max %.8g\n', class(I), double(min(I(:))), double(max(I(:))));
fprintf('D: %s, min %.8g, max %.8g\n', class(D), min(D(:)), max(D(:)));
fprintf('N: %s, min %.8g, max %.8g\n', class(N), min(N(:)), max(N(:)));

figure('Name','Q3(b)');          % (b)
subplot(2,2,1); imshow(I);          title('uint8');
subplot(2,2,2); imshow(D);          title('double - white');
subplot(2,2,3); imshow(D,[0 255]);  title('double [0 255]');
subplot(2,2,4); imshow(N);          title('im2double');

manual = D / 255;                % (c) same as N
figure('Name','Q3(c)'); imshow(manual); title('D/255');
fprintf('Max difference from N = %g\n', max(abs(manual(:) - N(:))));   % 0

back = im2uint8(N);              % (d)
imwrite(back, fullfile(answerFolder, 'gray_modified.png'));
isequal(back, I)                 % 1 = same

a = 0.5;                         % (e)
double(a)                        % 0.5
im2double(a)                     % 0.5
uint8(a)                         % 1
im2uint8(a)                      % 128

a = uint8(0.8)                   % (f) 1
double(a)                        % 1
im2double(a)                     % 0.0039


%% ASSIGNMENT Q4
clc; clear; close all;

answerFolder = fullfile(pwd, 'Assignment_Answers');
if ~exist(answerFolder, 'dir'), mkdir(answerFolder); end

B = double([0 50 100; 150 200 255]);

fig1 = figure('Name','Display comparison', 'Color','w');   % 'Color','w' = white background
ax1 = subplot(1,3,1); imshow(B);         colormap(ax1, gray(256)); title('imshow(B)');
ax2 = subplot(1,3,2); imshow(B,[0 255]); colormap(ax2, gray(256)); title('imshow(B,[0 255])');
ax3 = subplot(1,3,3); imagesc(B);        colormap(ax3, gray(256)); title('imagesc(B)');
colorbar; axis image; axis off;
sgtitle('Grayscale display comparison');                   % one title over all subplots
exportgraphics(fig1, fullfile(answerFolder,'display_comparison.png'), 'Resolution', 300);
% exportgraphics = save figure (300 = high quality). saveas(fig1,'x.png') also works.

fig2 = figure('Name','Pseudocolor comparison', 'Color','w');
ax4 = subplot(1,3,1); imagesc(B); colormap(ax4, gray(256));   colorbar; title('gray');
axis image; axis off;
ax5 = subplot(1,3,2); imagesc(B); colormap(ax5, jet(256));    colorbar; title('jet');
axis image; axis off;
ax6 = subplot(1,3,3); imagesc(B); colormap(ax6, spring(256)); colorbar; title('spring');
axis image; axis off;
sgtitle('Pseudocolor comparison');

camera = imread('cameraman.tif');                          % Q4(e)
copyPath = fullfile(answerFolder, 'cameraman_copy.png');
imwrite(camera, copyPath);                                 % save
camera_copy = imread(copyPath);                            % read back
figure; imshow(camera_copy); title('cameraman\_copy.png'); % \_ shows an underscore


%% ASSIGNMENT Q5: BIT PLANES
clc; clear; close all;

I = imread('cameraman.tif');
dec2bin(150, 8)                  % '10010110'
128 + 16 + 4 + 2                 % = 150 (check)

CD = double(I);
bp = cell(1,8);
for k = 0:7
    bp{k+1} = mod(floor(CD/2^k), 2);
end                              % <- end was missing

figure('Name','Q5(c)');
subplot(3,3,1); imshow(I); title('Original');
for k = 0:7
    subplot(3,3,k+2); imshow(bp{k+1});
    title(['Bit ' num2str(k) ', weight ' num2str(2^k)]);
end                              % <- end was missing

R = zeros(size(CD));
for k = 0:7
    R = R + 2^k * bp{k+1};       % rebuild
end                              % <- end was missing; uint8 and figure go AFTER the loop
R = uint8(R);

figure('Name','Q5(d)');
subplot(1,2,1); imshow(I); title('Original');
subplot(1,2,2); imshow(R); title('Reconstructed (8 planes)');

A567 = uint8(32*bp{6} + 64*bp{7} + 128*bp{8});   % bits 5,6,7 only
figure('Name','Q5(e)'); imshow(A567); title('Planes 5,6,7 only');
isequal(R, I)                    % 1 = exact


%% ASSIGNMENT Q6: ONION + FOLDER
clc; clear; close all;

onion = imread('onion.png');
figure; imshow(onion); title('onion.png');

inputFolder  = 'C:\MyImages';    % change to your folder with .jpeg files
answerFolder = fullfile(pwd, 'Assignment_Answers');
if ~exist(answerFolder, 'dir'), mkdir(answerFolder); end

files = dir(fullfile(inputFolder, '*.jpeg'));
for k = 1:length(files)
    name = files(k).name;
    img = imread(fullfile(inputFolder, name));
    figure; imshow(img); title(name, 'Interpreter','none'); pause(1);
    if size(img,3) == 3          % RGB?
        g = rgb2gray(img);
    else                         % already gray
        g = img;
    end                          % <- end was missing; resize must be AFTER the if
    g = imresize(g, [128 128]);
    [~, base] = fileparts(name);
    imwrite(g, fullfile(answerFolder, ['gray128_' base '.png']));
end                              % <- end was missing


%% PART 20: HISTOGRAM
clc; clear; close all;

a = imread('cameraman.tif');
j = histeq(a);                              % auto equalization
L = imadjust(a, [0 0.5], [0.4 1.0]);        % manual: 0-0.5 mapped to 0.4-1.0

figure;
subplot(3,2,1); imshow(a); title('Original');
subplot(3,2,2); imhist(a); title('Original hist');
subplot(3,2,3); imshow(j); title('Equalized');
subplot(3,2,4); imhist(j); title('Equalized hist');
subplot(3,2,5); imshow(L); title('Manual');
subplot(3,2,6); imhist(L); title('Manual hist');


%% PART 21: BRIGHTNESS  s = r + b
clc; clear; close all;

I = imread('cameraman.tif');
H = imadd(I, 50);                % brighter
G = imsubtract(I, 60);           % darker
figure;
subplot(1,3,1); imshow(I); title('Original');
subplot(1,3,2); imshow(H); title('+50');
subplot(1,3,3); imshow(G); title('-60');


%% PART 22-25: NEGATIVE, CONTRAST, LOG, GAMMA
clc; clear; close all;

j = imread('peppers.png');

neg = imcomplement(j);                      % negative: 255 - r
figure;
subplot(1,2,1); imshow(j);   title('Original');
subplot(1,2,2); imshow(neg); title('Negative');

q1 = imadjust(j, [0.2 0.8], [0 1]);         % contrast stretch (you choose limits)
q2 = imadjust(j, stretchlim(j), [0 1]);     % stretchlim = MATLAB finds the limits itself
figure;
subplot(1,3,1); imshow(j);  title('Original');
subplot(1,3,2); imshow(q1); title('Stretch [0.2 0.8]');
subplot(1,3,3); imshow(q2); title('Stretch stretchlim');

figure;
subplot(1,2,1); imhist(rgb2gray(j));  title('Original hist');   % imhist needs gray
subplot(1,2,2); imhist(rgb2gray(q2)); title('Stretched hist');

D = im2double(j);                           % 0-1 for log and gamma
logImage = (1/log(2)) * log(1 + D);         % log: s = c*log(1+r)
op  = D .^ 0.5;                             % gamma 0.5 -> brighter
op1 = D .^ 2.0;                             % gamma 2 -> darker

figure;
subplot(1,4,1); imshow(j);        title('Original');
subplot(1,4,2); imshow(logImage); title('Log');
subplot(1,4,3); imshow(op);       title('Gamma 0.5');
subplot(1,4,4); imshow(op1);      title('Gamma 2');


%% PART 26-29: NOISE + FILTERS
clc; clear; close all;

I = imread('cameraman.tif');
g = imnoise(I, 'gaussian', 0, 0.01);        % grainy noise
s = imnoise(I, 'salt & pepper', 0.05);      % white/black dots

% Average filter
H = fspecial('average', [3 3]);             % 3x3 kernel, all 1/9
disp(H)
J = imfilter(I, H, 'replicate');
K = imfilter(g, H, 'replicate');
M = imfilter(s, H, 'replicate');
figure;
subplot(3,2,1); imshow(I); title('Original');
subplot(3,2,2); imshow(J); title('Smooth original');
subplot(3,2,3); imshow(g); title('Gaussian noise');
subplot(3,2,4); imshow(K); title('Smooth gaussian');
subplot(3,2,5); imshow(s); title('Salt & pepper');
subplot(3,2,6); imshow(M); title('Smooth S&P');

% Gaussian filter (two ways)
J2 = imgaussfilt(s, 4);                     % way 1: sigma 4 (strong blur)
Hg = fspecial('gaussian', [3 3], 4);        % way 2: make kernel, then imfilter
disp(Hg)
K2 = imfilter(s, Hg, 'replicate');

% Median filter
M2 = medfilt2(s, [3 3]);                    % BEST for salt & pepper

figure;
subplot(1,4,1); imshow(s);  title('Salt & pepper');
subplot(1,4,2); imshow(J2); title('imgaussfilt');
subplot(1,4,3); imshow(K2); title('fspecial gaussian');
subplot(1,4,4); imshow(M2); title('Median');


%% ADDED: CLAHE (adaptive histogram equalization) - from lecture slides
clc; clear; close all;

I = imread('cameraman.tif');
K = histeq(I);                   % global equalization (whole image)
J = adapthisteq(I);              % CLAHE: small tiles, more natural

figure;
subplot(3,2,1); imshow(I); title('Original');
subplot(3,2,2); imhist(I); title('Hist original');
subplot(3,2,3); imshow(K); title('histeq');
subplot(3,2,4); imhist(K); title('Hist histeq');
subplot(3,2,5); imshow(J); title('CLAHE (adapthisteq)');
subplot(3,2,6); imhist(J); title('Hist CLAHE');


%% ADDED: GAMMA WITH imadjust (4th input)
clc; clear; close all;

I = imread('cameraman.tif');
L = imadjust(I, [0 0.4], [0 0.8], 0.2);   % gamma < 1 -> brighter
M = imadjust(I, [0 0.4], [0 0.8], 1.2);   % gamma > 1 -> darker
figure;
subplot(1,3,1); imshow(I); title('Original');
subplot(1,3,2); imshow(L); title('Gamma 0.2 (brighter)');
subplot(1,3,3); imshow(M); title('Gamma 1.2 (darker)');


%% ADDED: SHARPENING - from lecture slides
clc; clear; close all;

I = imread('cameraman.tif');
S = imsharpen(I);                % makes edges stronger (opposite of smoothing)
figure;
subplot(1,2,1); imshow(I); title('Original');
subplot(1,2,2); imshow(S); title('Sharpened (imsharpen)');
