Fs = 44100;
recObj = audiorecorder(Fs, 16, 1);

disp(['Start playing a note...']);
recordblocking(recObj, 2);
disp('Recording complete.');

audioData = getaudiodata(recObj);
amplifiedSignal = audioData * 15; 

N = length(audioData);
Y = fft(audioData);
f = (0:N-1)*(Fs/N);
P = abs(Y/N);

plot(f(1:N/2), P(1:N/2));
title('Frequency Spectrum');
xlabel('Frequency (Hz)');
ylabel('Magnitude');

[~, idx] = max(P(1:N/2));
dominantFreq = f(idx);
disp(['Dominant Frequency: ', num2str(dominantFreq), ' Hz']);
targetFreqs = [82.41, 110.00, 146.83, 196.00, 246.94, 329.63];
[~, closestString] = min(abs(targetFreqs - dominantFreq));

disp(['Closest string: String ', num2str(closestString)]);
disp(['Target frequency: ', num2str(targetFreqs(closestString)), ' Hz']);

tuningError = dominantFreq - targetFreqs(closestString);
if abs(tuningError) < 1
    disp('String is in tune!');
elseif tuningError > 0
    disp('String is sharp.');
else
    disp('String is flat.');
end

note = getNoteFromFrequency(dominantFreq);

disp(['Detected Note: ', note]);

function note = getNoteFromFrequency(freq)
    noteFrequencies = [82.41, 110.00, 146.83, 196.00, 246.94, 329.63];
    noteNames = ["E2", "A2", "D3", "G3", "B3", "E4"];
    
    differences = abs(noteFrequencies - freq);
    [~,idx] = min(differences);
    
    note = noteNames(idx);
end
