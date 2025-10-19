function recoms = recommendations(path, liked_theme, num_recoms, min_reviews, num_features)
    # TODO: Get the best `num_recoms` recommandations similar ; 'liked_theme'.
    % folosim read_mat pentru a citi matricea de la path
    matrice = read_mat(path);
    % cream matricea redusa
    preprocess_matrix = preprocess(matrice, min_reviews);
    % aplicam functia svds pentru a gasi matricea V
    [U, S, V] = svds(preprocess_matrix, num_features);

    liked_theme_vector = V(liked_theme, :)';
    [n m] = size(V);
    similarities = zeros(n, 1);
    % Calculam similaritatea cosinus pentru fiecare tema
    for j = 1:n
        similarities(j) = cosine_similarity(liked_theme_vector, V(j, :)');
    endfor

    similarities(liked_theme) = -1;
    indices = (1:n)';
    % Sortam vectorul de similaritati si pastram indicii
    for i = 1:n - 1

        for j = i + 1:n

            if similarities(j) > similarities(i)
                % Interschimbare valori
                temp = similarities(i);
                similarities(i) = similarities(j);
                similarities(j) = temp;
                % Interschimbare indici
                temp_idx = indices(i);
                indices(i) = indices(j);
                indices(j) = temp_idx;
            end

        end

    end
    recoms = indices(1:num_recoms);
    %display(recoms);
    % Transformare in vector linie
    aux = zeros(0, 0);

    for i = 1:numel(recoms)
        aux(i) = recoms(i);
    end

    recoms = aux;
    %display(recoms);
end
