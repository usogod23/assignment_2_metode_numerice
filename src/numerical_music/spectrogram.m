function [S, f, t] = spectrogram(signal, fs, window_size)
    num_samples = length(signal);
    num_windows = floor(num_samples / window_size);

    S = zeros(window_size, num_windows);

    for i = 1:num_windows
        % calculam indicele de start
        start_idx = (i - 1) * window_size + 1;
        % calculam indicele de end
        end_idx = start_idx + window_size - 1;
        % aplicam hanning pe fereastra de semnal
        windowed_signal = hanning(window_size) .* signal(start_idx:end_idx);
        % calculam FFT pe fereastra de semnal
        fft_result = fft(windowed_signal, 2 * window_size);
        % pastram doar jumatatea pozitiva a spectrului si stocam in S
        S(:, i) = abs(fft_result(1:window_size));
    end

    %vectorul de frecvente
    f = (0:window_size - 1)' * (fs / (2 * window_size));
    %vectorul de timp
    t = (0:num_windows - 1)' * (window_size / fs);

end
