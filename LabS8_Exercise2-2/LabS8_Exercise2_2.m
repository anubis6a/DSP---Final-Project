%Author: Devon Higgs

%% 2.2.1 a
% Generate triangle wave
% (a) Write a simple MATLAB script that will generate a periodic triangle 
% wave once the period is given. The DC level of the triangle wave should 
% be zero, and the peak amplitude should be equal to 0.5. Here is a MATLAB 
% one-liner that can form the basis of this script:
%tt=0:(1/fs):tStop;qq=rem(tt,T);xx=Amp*(abs(qq-(0.5*T))-0.25*T);
%The values of fs, tStop, T, Amp will have to be determined.

%% 2.2.1 b
% (b) Generate a triangle wave with a period of 10 msec, using a sampling 
% rate of fs D 10000 Hz. The duration should be 3 secs. Then make a plot 
% of a short section of the signal consisting of 3–5 periods
% to verify that you have the correct time waveform.

clear;
clc;
close all;

% Define parameters
fs = 10000;       % Sampling frequency (Hz)
tStop = 1;        % Duration (seconds)
T = 0.01;         % Period (10 ms)
%peak = 0.5 = 0.25*0.01*Amp
Amp = 200;        % Peak amplitude = 0.5

% Generate triangle wave
tt = 0:(1/fs):tStop;qq = rem(tt,T);xx = Amp*(abs(qq-(0.5*T))-0.25*T);

% Plot 4 periods of the triangle wave
figure;
plot(tt,xx);
grid on;
xlabel('Time (seconds)');
ylabel('Amplitude');
title('Triangle Wave - 4 Periods');
xlim([0 4*T]);
ylim([-0.5 0.5]);

%% 2.2.1 c
% (c) Make a spectrogram with a long section duration.3 It is important to 
% pick a section duration that is equal to an integer number of periods of 
% the periodic triangular waveform created in the previous part.
% Define TSECT to get exactly 5 periods, and then determine the section 
% length LSECT (an integer) to be used in plotspec.

%Tsect = 5T = 0.05, Lsect = Tsect*L = 0.05*10000 = 500
TSECT = 5*T;          % Section duration (5 periods)
LSECT = TSECT*fs;     % Section length (500 samples)
figure;
plotspec(xx,fs,LSECT); 
title('Spectrogram of 10 ms Triangle Wave');

%% 2.2.1 d
% (d) You should expect to see a “harmonic line spectrum” in the spectrogram. 
% Since frequency is along the vertical axis, the harmonic lines will appear 
% as horizontal lines in the spectrogram. Make a list of all
% the harmonic frequencies that you can see in the spectrogram.
fprintf("Lines at 100, 300, 500, 700, 900 ...")
fprintf("Each of the harmonic lines have a 200 separation in frequency starting at 100")

%% 2.2.1 e
% (e) Determine the fundamental frequency for the harmonic lines.
fprintf("There is a separation for each frequency by 200")

%% 2.2.1 f
% (f) Measure the amplitudes of the first and third harmonic lines by using 
% MATLAB’s Data Cursor after zooming in on those parts of the spectrogram image. 
% Record the values for the amplitudes and compute the ratio.

fprintf("Base line: 50.6, Line at 300: 5.6, Line at 500: 2.0")

%% 2.2.2 a
% (a) In the language of dB, a factor of two is “6 dB.” In other words, if 
% B2 is 6 dB bigger than B1, then it is twice as big (approximately). 
% Explain why this statement is true.

%db = 20*log10(a1/b1)
%20*log10(2) = 6db

%% 2.2.2 b
% (b) The nonzero Fourier coefficients of the triangular wave are 
% ak  = -2/(pi^2 *k^2)
% Determine the dB difference between a1 and a3. In other words, a3 is 
% how many dB below a1. Furthermore, explain why the dB difference 
% depends only on the k indices.

%a3 will be 1/9 the strength of a1. The different harmonics resonate with
%different strengths based upon sine since it is only odd indicies. These
%strengnths are entirely predicatable once you know the original magnitude
%since that is the required ratio for a triangle. 

%% 2.2.2 c
% (c) Determine (in dB) how far a15 is below a1 for the periodic triangular wave.

%The line for a 15 will be 100+(15*200) = 3100 hz
%The line strength in dB will be
a15 = 20*log10(1/(15^2))

%% 2.2.3
% A variation of the SP-First function plotspec has been written to 
% incorporate the dB amplitude scale. This new function is called plotspecDB, 
% and its calling template is shown below:
%function him = plotspecDB(xx,fsamp,Lsect,DBrange)
% PLOTSPECDB plot a Spectrogram as an image
% (display magnitude in decibels)
% usage: him = plotspec(xx,fsamp,Lsect,DBrange)
% him = handle to the image object
% xx = input signal
% fsamp = sampling rate
% Lsect = section length (integer, power of 2 is a good choice)
% amount of data to Fourier analyze at one time
% DBrange = defines the minimum dB value; max is always 0 dB

%% 2.2.3 a
% (a) Create a “dB-Spectrogram” for the 10-msec periodic triangular wave 
% generated in Sect. 2.2.1. Use a dBrange equal to 80 dB. Notice that many 
% more spectrum lines are now visible. List the frequencies of all the 
% harmonic spectrum lines, or give a general formula.

figure;
plotspecDB(xx,fs,LSECT,80);
title('dB Spectrogram - 10 ms Triangle Wave');

fprintf("Frequency of spectra: f = 100 + (200*k-1) where K is only odd.");


%% 2.2.3 b
% Generate a second triangle wave by changing the period to 20 msec. 
% Then make the dB-Spectrogram of this 20-msec triangle wave, being careful 
% to select the section duration as an integer number of periods. From the 
% spectrogram, determine the fundamental frequency and also the frequency of 
% the highest harmonic line. Also, determine the harmonic number for the 
% highest frequency, e.g., the 17th or 31st, etc

% Second 20-ms triangle wave dB spectrogram
fs = 10000;
T = 0.02;
tStop = 1;
Amp = 100;

tt = 0:1/fs:tStop; qq = rem(tt,T); xx = Amp*(abs(qq-0.5*T)-0.25*T);

% Select 5 periods
TSECT = 5*T;
LSECT = TSECT*fs;

% Plot dB spectrogram
figure;
plotspecDB(xx,fs,LSECT,80);
title('dB Spectrogram - 20 ms Triangle Wave');

%The base line is 50 and then add 100 to each increment up. The fundamental
%frequency is 50 because k is 1,3,5 so 100 between those increments.
%The highest is at 4950 which is number 91. (4900/50 +1) = 91

%% 2.2.3 c 
% For the 20-msec triangle wave, measure the amplitudes (in dB) of the 
% first and third harmonic lines by using MATLAB’s Data Cursor after 
% zooming in on those parts of the spectrogram image. Compare
% the dB difference to the ratio obtained in Section 2.2.1, part (f)

%base line: 0
%a3: -19.08
%a5: -27.9

%The ratio is the same, just represented in dB
%% 2.2.3 d
% (d) Change the period to 4 msec and make another dB-Spectrogram. Be 
% careful to select the section duration as an integer number of periods. 
% This period is shorter but the frequency separation of the harmonic lines 
% is greater. Notice that this inverse relationship was also true when 
% comparing the 20 msec case to the 10 msec case.

% 4-ms wave triangle wave dB spectrogram

fs = 10000;
T = 0.004;
tStop = 1;
Amp = 500;

% Generate triangle wave
tt = 0:1/fs:tStop;qq = rem(tt,T);xx = Amp*(abs(qq-0.5*T)-0.25*T);

% Select 5 periods
TSECT = 5*T;
LSECT = TSECT*fs;

% Plot dB spectrogram
figure;
plotspecDB(xx,fs,LSECT,80);
title('dB Spectrogram - 4 ms Triangle Wave');

%% Function PlotSpec

function him = plotspec(xx,fsamp,Lsect)
%PLOTSPEC   plot a Spectrogram as an image
%         (take care of all the default settings)
%  usage:   him = plotspec(xx,fsamp,Lsect)
%      him = handle to the image object
%       xx = input signal
%    fsamp = sampling rate
%    Lsect = section length (integer number of samples, should be power of 2)
%              amount of data to Fourier analyze at one time
%
% USE this function ONLY if you do NOT have specgram

% 18-Oct-98 J McClellan
% 26-Oct-98 added window length
% 20-Sept-00 changed window length to section length


% if( exist('specgram'))
% 	disp(' ')
% 	disp('??? Why are you using this function, you seem to have SPECGRAM');
% 	disp(' ')
% end
    if( nargin<3 )
	    Lsect = 256;
    end
    if( nargin<2 )
	    disp('PLOTSPEC: Sampling Frequency defaulting to 8000 Hz')
	    fsamp = 8000;
    end
    if( length(xx)<1000 )
	    warning('PLOTSPEC: Signal length must be greater than 1000 to get a reasonable spectrogram')
    end
    Lfft = Lsect;
    Noverlap = round(Lsect/2);  %-- overlap defaults to 50%
    [B,F,T] = spectgr(xx,Lfft,fsamp,Lsect,Noverlap);
    him = imagesc(T,F,abs(B));
    axis xy
    colormap(1-gray)   %-- use colormap(jet) if you like bright colors !

end
%% Function PlotSpecDB

function him = plotspecDB(xx,fsamp,Lsect,DBrange)
%PLOTSPECDB   plot a Spectrogram as an image
%         (display magnitude in decibels)
%  usage:   him = plotspec(xx,fsamp,Lsect,DBrange)
%      him = handle to the image object
%       xx = input signal
%    fsamp = sampling rate
%    Lsect = section length (integer, power of 2 is a good choice)
%              amount of data to Fourier analyze at one time
%  DBrange = defines the minimum dB value; max is 0 dB

% 16-Feb-2013 J McClellan, created from plotspec.m

    if( nargin<4 )
        disp('PLOTSPECDB: DB range defaulting to 60 dB')
        DBrange = 60;
    end
    if( nargin<3 )
	    Lsect = 256;  %- default section length is 256
    end
    if( nargin<2 )
	    disp('PLOTSPECDB: Sampling Frequency defaulting to 8000 Hz')
	    fsamp = 8000;
    end
    if( length(xx)<1000 )
	    warning('PLOTSPECDB: Signal length must be greater than 1000 to get a reasonable spectrogram')
    end
    Lfft = Lsect;
    Noverlap = round(Lsect/2);  %-- overlap defaults to 50%
    [B,F,T] = spectgr(xx,Lfft,fsamp,Lsect,Noverlap);
    Bdb = 20*log10(abs(B));
    Bmax = max(Bdb(:));
    Bdb = Bdb - Bmax;
    Bmin = - DBrange;
    Bdb = Bdb.*(Bdb>=Bmin) + Bmin.*(Bdb<Bmin);
    him = imagesc(T,F,Bdb);
    axis xy
    colormap(1-gray)   %-- use colormap(jet) if you like bright colors !

end