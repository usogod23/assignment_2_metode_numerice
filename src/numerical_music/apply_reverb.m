function signal_out = apply_reverb(signal, impulse_response)
    %verificam daca impulsul este stereo
    impulse_response = stereo_to_mono(impulse_response);
    % Aplicam convolutia FFT
    signal_out = fftconv(signal, impulse_response);
    % Normalizam semnalul de iesire
    max_val = max(abs(signal_out));
    signal_out = signal_out / max_val;
end
