function similarity = cosine_similarity(A, B)
    # TODO: Compute the cosine similarity between two column vectors.
    norma_A = norm(A);
    norma_B = norm(B);
    % Aplicam formulaa pentru cosine similarity
    similarity = sum(A .* B) / (norma_A * norma_B);
end
