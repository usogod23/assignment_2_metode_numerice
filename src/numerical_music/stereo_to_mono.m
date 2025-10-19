function mono = stereo_to_mono(stereo)
    [n m] = size(stereo);
    mono = zeros(n, 1);
    % Folosim formula prezentat in documentatie
    for i = 1:n
        mono(i) = sum(stereo(i, :)) / m;
    end

    % Normalize
    mono = mono / max(abs(mono));
end
