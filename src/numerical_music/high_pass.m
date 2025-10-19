function signal = high_pass(signal, fs, cutoff_freq)
    F = fft(signal);
    n = length(signal);
    f = (0:n - 1) * (fs / n);
    m = ones(n, 1); % setam toata masca la 1

    for i = 1:n / 2

        if f(i) < cutoff_freq
            % daca frecventa este mai mica decat cutoff, setam la 0
            %  facem asta doar pentru prima jumatate deoarece masca este simetrica
            m(i) = 0;
            m(n - i + 1) = 0;
        end

    end
    % Aplicam producul Hadamard intre FFT si masca
    H = F .* m;
    % Inverse FFT pentru a obtine semnalul filtrat
    F_inv = ifft(H);
    % Normalizeazarea semnalului
    signal = real(F_inv);
    signal = signal / max(abs(signal));

end
