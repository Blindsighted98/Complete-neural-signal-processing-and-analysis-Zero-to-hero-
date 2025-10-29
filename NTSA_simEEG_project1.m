%%
%     COURSE: Solved challenges in neural time series analysis
%    SECTION: Simulating EEG data
%      VIDEO: Project 1: Channel-level EEG data
% Instructor: sincxpress.com
%
%%

%%% INSTRUCTIONS:
% The goal of this assignment is to simulate time series data
% that can be used to test time-series analysis methods.
% For each section below: 
%   1) Complete the MATLAB code
%   2) Put the data into the EEG structure
%      - Make sure all relevant fields are accurate (EEG.data, EEG.pnts, EEG.trials, EEG.srate, EEG.nbchan, EEG.times)
%   3) Use function plot_simEEG to plot some data

%% 1) pure phase-locked sine wave

% parameters
EEG.srate  = 500; % sampling rate in Hz
EEG.pnts   = 1500;
EEG.trials = 30;
EEG.nbchan = 23;

sinefreq = 6.75; % in Hz

% time vector
EEG.times = (0:EEG.pnts-1)/EEG.srate;


% loop over channels and create data
for chani=1:EEG.nbchan
    for triali=1:EEG.trials
        % data as a sine wave
        EEG.data(chani,:,triali) = sin(2*pi*sinefreq*EEG.times);
    end
end


% plot an ERP from one channel
figure(1), clf
plot(EEG.times,squeeze(mean(EEG.data(10,:,:),3)),'linew',2)
xlabel('Time (s)'), ylabel('Activity')
title('ERP from channel 10')


% the function below takes at least one argument (EEG),
% and optionally a second argument (channel number),
% and optionally a third argument (figure number)
plot_simEEG(EEG,2,3)

%% 2) Non-phase-locked sine wave

% hint: copy/paste the code above but add something inside the sine 
%       function on each trial.


% parameters
EEG.srate  = 500; % sampling rate in Hz
EEG.pnts   = 1500;
EEG.trials = 30;
EEG.nbchan = 23;

sinefreq = 6.75; % in Hz

% time vector
EEG.times = (0:EEG.pnts-1)/EEG.srate;


% loop over channels and create data
for chani=1:EEG.nbchan
    for triali=1:EEG.trials
        % data as a sine wave
        %phases=randn(1,size(EEG.times,2))*2*pi;
        phases=randn*2*pi;
        EEG.data(chani,:,triali) = sin(2*pi*sinefreq*EEG.times+phases);
    end
end


% plot an ERP from one channel
figure(1), clf
plot(EEG.times,squeeze(mean(EEG.data(10,:,:),3)),'linew',2)
xlabel('Time (s)'), ylabel('Activity')
title('ERP from channel 10')


% the function below takes at least one argument (EEG),
% and optionally a second argument (channel number),
% and optionally a third argument (figure number)
plot_simEEG(EEG,2,3)

%% 3) multisine waves

% parameters
EEG.srate  = 500; % sampling rate in Hz
EEG.pnts   = 1500;
EEG.trials = 30;
EEG.nbchan = 23;
EEG.data=zeros(EEG.nbchan,EEG.pnts,EEG.trials);

sinefreq = 6.75; % in Hz

% time vector
EEG.times = (0:EEG.pnts-1)/EEG.srate;

% list of frequencies and corresponding amplitudes
frex = [ 3 5 16 ];
amps = [ 2 4 5  ];


% loop over channels and trials
for chani=1:EEG.nbchan
    for triali=1:EEG.trials
        % data as a sine wave plus noise
        for i=1:size(frex,2)
            EEG.data(chani,:,triali) = amps(i)*sin(2*pi*frex(i)*EEG.times)+EEG.data(chani,:,triali);
        end
        
    end
end
plot_simEEG(EEG,2,3)
%%% Question: What can you change in the code above to make the EEG
%             activity non-phase-locked over trials?
%             
%%% Question: Which of the plots look different for phase-locked vs. non-phase-locked?
%             (Hint: plot them in different figures to facilitate comparison.)
%             Are you surprised about the differences?

%% 4) nonstationary sine waves
EEG.srate  = 500; % sampling rate in Hz
EEG.pnts   = 1500;
EEG.trials = 30;
EEG.nbchan = 23;
EEG.data=zeros(EEG.nbchan,EEG.pnts,EEG.trials);

for chani=1:EEG.nbchan
    for triali=1:EEG.trials
        % hint: instantaneous frequency via interpolated random numbers
        freqmod = 20*interp1(rand(1,10),linspace(1,10,EEG.pnts));
        signal  = sin( 2*pi * ((EEG.times + cumsum(freqmod))/EEG.srate) );
        EEG.data(chani,:,triali)=signal;
    end
end
plot_simEEG(EEG,2,3)
%% 5) transient oscillations w/ Gaussian
% parameters
EEG.srate  = 500; % sampling rate in Hz
EEG.pnts   = 1500;
EEG.trials = 30;
EEG.nbchan = 23;
EEG.data=zeros(EEG.nbchan,EEG.pnts,EEG.trials);

sinefreq = 6.75; % in Hz

% time vector
EEG.times = (0:EEG.pnts-1)/EEG.srate;


peaktime = 1; % seconds
width = .12;
n=1;
ss=n/2*pi*sinefreq;
    
for chani=1:EEG.nbchan
    for triali=1:EEG.trials
        
        gaus = exp( -4*log(2)*(EEG.times-peaktime).^2 / (2*ss^2) );
        osc  = cos(2*pi*sinefreq*EEG.times);
        TranOsc=gaus.*osc;
        EEG.data(chani,:,triali)=TranOsc;
    end
end

plot_simEEG(EEG,1,3)


% then multiply the gaussian by a sine wave


%% 6) repeat #3 with white noise
%3) multisine waves


% parameters
EEG.srate  = 500; % sampling rate in Hz
EEG.pnts   = 1500;
EEG.trials = 30;
EEG.nbchan = 23;
EEG.data=zeros(EEG.nbchan,EEG.pnts,EEG.trials);

sinefreq = 6.75; % in Hz

% time vector
EEG.times = (0:EEG.pnts-1)/EEG.srate;

% list of frequencies and corresponding amplitudes
frex = [ 3 5 16 ];
amps = [ 2 4 5  ];


% loop over channels and trials
for chani=1:EEG.nbchan
    for triali=1:EEG.trials
        % data as a sine wave plus noise
        for i=1:size(frex,2)
            EEG.data(chani,:,triali) = amps(i)*sin(2*pi*frex(i)*EEG.times)+EEG.data(chani,:,triali);
        end
        EEG.data(chani,:,triali)=EEG.data(chani,:,triali)+15*randn(size(EEG.data(chani,:,triali)));
    end
end
plot_simEEG(EEG,2,3)




%% 7) repeat #5 with 1/f noise

% parameters
EEG.srate  = 500; % sampling rate in Hz
EEG.pnts   = 1500;
EEG.trials = 30;
EEG.nbchan = 23;
EEG.data=zeros(EEG.nbchan,EEG.pnts,EEG.trials);

sinefreq = 6.75; % in Hz

% time vector
EEG.times = (0:EEG.pnts-1)/EEG.srate;


% 1/f noise parameters
ed=50;
as=randn(1,floor(EEG.pnts/2)-1).*exp(-(1:floor(EEG.pnts/2)-1)/ed);
as = [as(1) as 0 as(:,end:-1:1)];

for chani=1:EEG.nbchan
    for triali=1:EEG.trials

        fc=as.*exp(1i*2*pi*rand(size(as)));
        EEG.data(chani,:,triali)=real(ifft(fc))*EEG.pnts;
        
    end
end

plot_simEEG(EEG,1,3)

%% pin
%% Pink noise (aka 1/f aka fractal)

%%% questions: what is the effect of changing the "ed" parameter?
%%%            which values make this time-domain signal look most like EEG?
% parameters
noiseamp=0.3;
EEG.trials = 30;
EEG.nbchan = 23;

% simulation details
EEG.srate = 500; % sampling rate in Hz
EEG.time  = -1:1/EEG.srate:2;
EEG.pnts  = length(EEG.time);
EEG.hz    = linspace(0,EEG.srate/2,floor(length(EEG.time)/2)+1);

% generate 1/f amplitude spectrum
ed = 50; % exponential decay parameter
half = floor(EEG.pnts/2); % = 750 if EEG.pnts = 1501
as_half = rand(1,half-1) .* exp(-(1:half-1)/ed);
as = [as_half(1) as_half 0 as_half(end:-1:1)];  % total length = 1501

EEG.data = zeros(EEG.nbchan,EEG.pnts,EEG.trials);

for chani = 1:EEG.nbchan
    for triali = 1:EEG.trials
        % Fourier coefficients
        fc = as .* exp(1i*2*pi*rand(size(as)));

        % inverse Fourier transform to create the noise
        EEG.data(chani,:,triali) = real(ifft(fc)) * EEG.pnts;
    end
end

plot_simEEG(EEG,1,3);



%%

