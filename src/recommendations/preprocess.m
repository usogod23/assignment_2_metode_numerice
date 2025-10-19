function reduced_mat = preprocess(mat, min_reviews)
    # TODO: Remove all user rows from `mat` that have strictly less then `min_reviews` reviews.
    [n m] = size(mat);
    reduced_mat = zeros(0, m);
    contor_linii = 0;

    for i = 1:n
        cnt = 0;

        for j = 1:m
            % Contorul numarului de recenzii pentru fiecare utilizator
            if mat(i, j) > 0
                cnt += 1;
            end

        end
        % Daca utilizatorul are mai mult sau egal cu min_reviews recenzii, il adaugam in reduced_mat
        if cnt >= min_reviews
            reduced_mat(contor_linii + 1, :) = mat(i, :);
            contor_linii += 1;
        end

    endfor

    % display(reduced_mat);

end
