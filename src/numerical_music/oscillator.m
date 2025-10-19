function x = oscillator(freq, fs, dur, A, D, S, R)
    value = 1 / fs;
    % cream un vector de timp de la 0 la dur cu pasul value
    time_vector = (0 : value : dur - value)';
    % numarul total de esantioane
    total_samples = length(time_vector);
    % cream unda de sinus dupa formula sin(2 * pi * f * t)
    sin_wave = sin(2 * pi * freq * time_vector);
    % calculam numarul de esantioane pentru fiecare faza a enevlopei
    attack_samples  = floor(A * fs);
    decay_samples   = floor(D * fs);
    release_samples = floor(R * fs);
    sustain_samples = total_samples - (attack_samples + decay_samples + release_samples);

    attack_env  = linspace(0, 1, attack_samples)';
    decay_env   = linspace(1, S, decay_samples)';
    sustain_env = S * ones(sustain_samples, 1);
    release_env = linspace(S, 0, release_samples)';
    % concatenam toate fazele enevlopei
    envelope = [attack_env; decay_env; sustain_env; release_env];
    % aplicam produsul Hadamard intre unda de sinus si enevlopă
    x = sin_wave .* envelope;
end
