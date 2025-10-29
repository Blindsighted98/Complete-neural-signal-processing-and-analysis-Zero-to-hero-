%%
%     COURSE: Solved problems in neural time series analysis
%    SECTION: Time-domain analyses
%      VIDEO: Project 2-2: ERP peak latency topoplot
% Instructor: sincxpress.com
%
%%

%% Loop through each channel and find the peak time of the ERP between 100 and 400 ms. 
%   Store these peak times in a separate variable, and then make a
%   topographical plot of the peak times. Repeat for a low-pass filtered ERP.

load sampleEEGdata.mat

%%
EEG.ERP=mean(EEG.data,3);
%calc indeces for 100 and 400 miliseconds in Times
TargetTIdx=dsearchn(EEG.times', [100,400]')';
PeakTimeInd=zeros(1,EEG.nbchan);

%calc indeces for peaks in the requested time intervals
for i=1:EEG.nbchan
    [~,PeakTimeInd(i)]=max(EEG.ERP(i,TargetTIdx(1):TargetTIdx(2)));
end
PeakTimes=EEG.times(PeakTimeInd+TargetTIdx(1)-1);
subplot(1,2,1)
topoplotIndie(PeakTimes, EEG.chanlocs, 'electrodes', 'numbers');
colorbar
clim([100,400])
colormap hot
title({'ERP peak times', '(100-400 ms)'})
%% filter
% first low-pass filter (windowed sinc function)

lowcut = 15;
filttime = -.3:1/EEG.srate:.3;
filtkern = sin(2*pi*lowcut*filttime) ./ filttime;

% adjust NaN and normalize filter to unit-gain
filtkern(~isfinite(filtkern)) = max(filtkern);
filtkern = filtkern./sum(filtkern);

% windowed sinc filter
filtkern = filtkern .* hann(length(filttime))';

% apply filter
erpFilt=zeros(EEG.nbchan,EEG.pnts);
for i=1:EEG.nbchan
    erpFilt(i,:) = filtfilt(filtkern,1,double(EEG.ERP));
end
% plot on top of unfiltered ERP
figure(1), hold on
plot(EEG.times,erpFilt(1,:),'r','linew',2)

%% plot