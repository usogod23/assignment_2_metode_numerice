function coef = vandermonde(x, y)
    % x = [x0, x1, ..., xn]'
    % y = [y0, y1, ..., yn]'
    % coef = [a0, a1, a2, ..., an]'

    % TODO: Calculate the Vandermonde coefficients
    n = length(x);

    Vand = zeros(n, n);
    
    for i = 1:n

        for j = 1:n
            Vand(i, j) = x(i)^(j - 1);
        end

    end

    coef = Vand \ y;
endfunction
