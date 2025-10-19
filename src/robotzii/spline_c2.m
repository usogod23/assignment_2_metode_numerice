function coef = spline_c2 (x, y)
    % Remember that the indexes in Matlab start from 1, not 0

    % si(x)   = ai + bi(x - xi) + ci(x - xi)^2 + di(x - xi)^3
    % si'(x)  =      bi         + 2ci(x - xi)  + 3di(x - xi)^2
    % si''(x) =                   2ci          + 6di(x - xi)

    n = length(x);
    U = 4 * (n - 1);
    A = zeros(U, U);
    b = zeros(U, 1);

    % TOOD 1: si(xi) = yi, i = 0 : n - 1
    index_rows = 1;

    for i = 1:n - 1
        A(index_rows, 4 * (i - 1) + 1) = 1; % ai
        b(index_rows) = y(i);
        index_rows = index_rows + 1;
    end

    % TODO 2: s_n-1(xn) = yn
    i = n - 1;
    h = x(i + 1) - x(i);
    A(index_rows, 4 * (i - 1) + 1) = 1;
    A(index_rows, 4 * (i - 1) + 2) = h;
    A(index_rows, 4 * (i - 1) + 3) = h^2;
    A(index_rows, 4 * (i - 1) + 4) = h^3;
    b(index_rows) = y(end);
    index_rows = index_rows + 1;

    % TODO 3: si(x_i+1) = s_i+1(x_i+1), i = 1 : n - 2
    for i = 1:n - 2
        h = x(i + 1) - x(i);
        A(index_rows, 4 * (i - 1) + 1) = 1;
        A(index_rows, 4 * (i - 1) + 2) = h;
        A(index_rows, 4 * (i - 1) + 3) = h^2;
        A(index_rows, 4 * (i - 1) + 4) = h^3;
        A(index_rows, 4 * i + 1) = -1;
        b(index_rows) = 0;
        index_rows = index_rows + 1;
    end

    % TODO 4: si'(x_i+1) = s_i+1'(x_i+1), i = 1 : n - 2
    for i = 1:n - 2
        h = x(i + 1) - x(i);
        A(index_rows, 4 * (i - 1) + 2) = 1;
        A(index_rows, 4 * (i - 1) + 3) = 2 * h;
        A(index_rows, 4 * (i - 1) + 4) = 3 * h^2;
        A(index_rows, 4 * i + 2) = -1;
        b(index_rows) = 0;
        index_rows = index_rows + 1;
    end

    % TODO 5: si''(x_i+1) = s_i+1''(x_i+1), i = 1 : n - 2
    for i = 1:n - 2
        h = x(i + 1) - x(i);
        A(index_rows, 4 * (i - 1) + 3) = 2;
        A(index_rows, 4 * (i - 1) + 4) = 6 * h;
        A(index_rows, 4 * i + 3) = -2;
        b(index_rows) = 0;
        index_rows = index_rows + 1;
    end

    % TODO 6: s0''(x0) = 0
    A(index_rows, 3) = 2; % c0
    b(index_rows) = 0;
    index_rows = index_rows + 1;

    % TODO 7: s_n-1''(x_n) = 0
    h = x(end) - x(end - 1);
    A(index_rows, 4 * (n - 2) + 3) = 2; 
    A(index_rows, 4 * (n - 2) + 4) = 6 * h; 
    b(index_rows) = 0;
    % Solve the system of equations
    coef = A \ b;
end
