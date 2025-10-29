%%
%     COURSE: Solved problems in neural time series analysis
%    SECTION: Time-domain analyses
%      VIDEO: Project 2-1: Quantify the ERP as peak-mean or peak-to-peak
% Instructor: sincxpress.com
%
%%

load sampleEEGdata.mat

% channel to pick
chan2use = 'o1';

chanidx=find(strcmpi({EEG.chanlocs.labels},chan2use));

% time window for negative peak
% Mike's choices: 
negpeaktime = [50 110 ];
negpeaktimeidx=dsearchn(EEG.times',negpeaktime');
pospeaktime = [110 170 ];
pospeaktimeidx=dsearchn(EEG.times',pospeaktime');

%%% compute ERP
erp = double( mean(EEG.data(chanidx,:,:),3) );

% plot ERP
figure(1), clf
plot(EEG.times,erp,'k','linew',1)
set(gca,'xlim',[-300 1000])

% plot patches over areas
ylim = get(gca,'ylim');
ph1 = patch(EEG.times(negpeaktimeidx([1 1 2 2])),ylim([1 2 2 1]),'y');
ph2 = patch(EEG.times(pospeaktimeidx([1 1 2 2])),ylim([1 2 2 1]),'g');
set(ph1,'facealpha',.8,'edgecolor','none')
set(ph2,'facealpha',.8,'edgecolor','none')


% move the patches to the background
set(gca,'Children',flipud( get(gca,'Children') ))

%% first low-pass filter (windowed sinc function)

lowcut = 15;
filttime = -.3:1/EEG.srate:.3;
filtkern = sin(2*pi*lowcut*filttime) ./ filttime;

% adjust NaN and normalize filter to unit-gain
filtkern(~isfinite(filtkern)) = max(filtkern);
filtkern = filtkern./sum(filtkern);

% windowed sinc filter
filtkern = filtkern .* hann(length(filttime))';



% inspect the filter kernel
figure(2), clf
subplot(211)
plot(filtkern,'k','linew',2);
xlabel('Time (s)')
title('Time domain')


subplot(212)
hz = linspace(0,EEG.srate,length(filtkern));
plot(hz,'ks-','linew',2)
set(gca,'xlim',[0 lowcut*3])
xlabel('Frequency (Hz)'), ylabel('Gain')
title('Frequency domain')

%% now filter the ERP and replot

% filter order
filtord = round( 18 * (lowcut*1000/EEG.srate) );
% 

% apply filter
erp_filterd = filtfilt(filtkern,1,erp);

% plot on top of unfiltered ERP

figure(1), hold on  
plot(EEG.times,erp_filterd,'r','linew',1)
set(gca,'xlim',[-300 1000])

% % plot patches over areas
% ylim = get(gca,'ylim');
% ph1 = patch(EEG.times(negpeaktimeidx([1 1 2 2])),ylim([1 2 2 1]),'y');
% ph2 = patch(EEG.times(pospeaktimeidx([1 1 2 2])),ylim([1 2 2 1]),'y');
% set(ph1,'facealpha',.8,'edgecolor','none')
% set(ph2,'facecolor','g','edgecolor','none')


% move the patches to the background
% set(gca,'Children',flipud( get(gca,'Children') ))


%% peak-to-peak voltages and timings

%%%% first for unfiltered ERP
[unfiltered_FirstPeack_Voltage,unfiltered_FirstPeack_Time] =min(erp(negpeaktimeidx(1):negpeaktimeidx(2)));
[unfiltered_SecondPeack_Voltage,unfiltered_SecondPeack_Time]=max(erp(pospeaktimeidx(1):pospeaktimeidx(2)));
unfiltered_FirstPeack_Time=EEG.times(unfiltered_FirstPeack_Time+negpeaktimeidx(1)-1);


unfiltered_ERP_peak_to_peak_voltage=unfiltered_FirstPeack_Voltage-unfiltered_SecondPeack_Voltage;
unfiltered_SecondPeack_Time=EEG.times(unfiltered_SecondPeack_Time+pospeaktimeidx(1)-1);

% unfiltered_FirstPeack_Index=find(erp==unfiltered_FirstPeack_Voltage);
unfiltered_SecondPeack_Index=find(erp==unfiltered_SecondPeack_Voltage);
erpP2P=unfiltered_FirstPeack_Time-unfiltered_SecondPeack_Time;
% unfiltered_DeltaVolt=
% unfiltered_Deltatime=
% find minimum/maximum peak values and peak times


% ERP timings


% get results (peak-to-peak voltage and latency)



%%%% then for low-pass filtered ERP
%% then for low-pass filtered ERP
% [filtered_FirstPeack_Voltage,filtered_FirstPeack_Time] =min(erp_filterd(pospeaktimeidx(1):pospeaktimeidx(2)));
% [filtered_SecondPeack_Voltage,filtered_SecondPeack_Time]=max(erp_filterd(negpeaktimeidx(1):negpeaktimeidx(2)));
% filtered_ERP_peak_to_peak_voltage=filtered_FirstPeack_Voltage-filtered_SecondPeack_Voltage;
% 
% filtered_FirstPeack_Index=find(erp_filterd==filtered_FirstPeack_Voltage);
% filtered_SecondPeack_Index=find(erp_filterd==filtered_SecondPeack_Voltage);
% filtered_ERP_peak_to_peak_Time=EEG.times(filtered_FirstPeack_Index)-EEG.times(filtered_SecondPeack_Index);
% 
% [unfiltered_FirstPeack_Voltage,unfiltered_FirstPeack_Time] =min(erp(negpeaktimeidx(1):negpeaktimeidx(2)));
% [unfiltered_SecondPeack_Voltage,unfiltered_SecondPeack_Time]=max(erp(pospeaktimeidx(1):pospeaktimeidx(2)));
% unfiltered_FirstPeack_Time=EEG.times(unfiltered_FirstPeack_Time+negpeaktimeidx(1)-1);
%%%%%%%%%%%%%%%%%%%%%
[filtered_FirstPeack_Voltage,filtered_FirstPeack_Time] =min(erp_filterd(negpeaktimeidx(1):negpeaktimeidx(2)));
[filtered_SecondPeack_Voltage,filtered_SecondPeack_Time]=max(erp_filterd(pospeaktimeidx(1):pospeaktimeidx(2)));
filtered_FirstPeack_Time=EEG.times(filtered_FirstPeack_Time+negpeaktimeidx(1)-1);


filtered_ERP_peak_to_peak_voltage=filtered_FirstPeack_Voltage-filtered_SecondPeack_Voltage;
filtered_SecondPeack_Time=EEG.times(filtered_SecondPeack_Time+pospeaktimeidx(1)-1);

% unfiltered_FirstPeack_Index=find(erp==unfiltered_FirstPeack_Voltage);
filtered_SecondPeack_Index=find(erp==filtered_SecondPeack_Voltage);
erpFP2P=filtered_FirstPeack_Time-filtered_SecondPeack_Time;
% 
% filtered_DeltaVolt=
% filtered_Deltatime=
% find minimum/maximum peak values and peak times


% ERP timings


% get results (peak-to-peak voltage and latency)


%% Report the results in the command window

% clear the screen
clc

fprintf('\nRESULTS FOR PEAK POINT:')
% fprintf('\n   Peak-to-peak on unfiltered ERP: %5.4g muV, %4.3g ms span.',erpP2P,erpP2Plat)
% fprintf('\n   Peak-to-peak on filtered ERP:   %5.4g muV, %4.3g ms span.\n\n',erpFP2P,erpFP2Plat)
fprintf('\n   Peak-to-peak on unfiltered ERP: %5.4g muV, %4.3g ms span.',unfiltered_ERP_peak_to_peak_voltage,erpP2P)
fprintf('\n   Peak-to-peak on filtered ERP:   %5.4g muV, %4.3g ms span.\n\n',unfiltered_ERP_peak_to_peak_voltage,erpFP2P)

%%

%% repeat for mean around the peak

% time window for averaging (one-sided!!)
win = 10; % in ms
winSrate=round(win/1000*EEG.srate);

% now convert to indices
[~,erpMinTime]=min(erp(negpeaktimeidx(1):negpeaktime(2)));
[~,erpMaxTime]=max(erp(pospeaktimeidx(1):pospeaktime(2)));

erpMinTime=erpMinTime+negpeaktime(1)-1;
erpMaxTime=erpMaxTime+pospeaktime(1)-1;

erpMin=mean(erp(erpMinTime-win:erpMinTime+win));
erpMax=mean(erp(erpMaxTime-win:erpMaxTime+win));
% filtered_NegIndicesss=filtered_FirstPeack_Index:filtered_FirstPeack_Index+winSrate;
% unfiltered_NegIndicesss=unfiltered_FirstPeack_Index:unfiltered_FirstPeack_Index+winSrate;

% filtered_PosIndicesss=filtered_SecondPeack_Index:filtered_FirstPeack_Index+winSrate;
% unfiltered_PosIndicesss=unfiltered_SecondPeack_Index:unfiltered_SecondPeack_Index+winSrate;
%%%% first for unfiltered ERP

% find minimum/maximum peak times


% adjust ERP timings


% % now find average values around the peak time
% filtered_mean_neg=mean(erp(filtered_NegIndicesss));
% filtered_mean_pos=mean(erp(filtered_PosIndicesss));
% unfiltered_mean_neg=mean(erp(unfiltered_NegIndicesss));
% unfiltered_mean_pos=mean(erp(unfiltered_PosIndicesss));
% 

% ERP timings


% get results (peak-to-peak voltage and latency)



%%%% then for low-pass filtered ERP

% find minimum/maximum peak values and peak times


% adjust ERP timings


% now find average values around the peak time


% adjust ERP timings


% get results (peak-to-peak voltage and latency)


%% Report the results in the command window

fprintf('\nRESULTS FOR WINDOW AROUND PEAK:')
fprintf('\n   Peak-to-peak on unfiltered ERP: %5.4g muV, %4.3g ms span.',erpP2P,erpP2Plat)
fprintf('\n   Peak-to-peak on filtered ERP:   %5.4g muV, %4.3g ms span.\n\n',erpFP2P,erpFP2Plat)

%% done.
