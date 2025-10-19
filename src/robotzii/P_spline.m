function y_interp = P_spline (coef, x, x_interp)
    % si(x)   = ai + bi(x - xi) + ci(x - xi)^2 + di(x - xi)^3, i = 0 : n - 1
    % coef = [a0, b0, c0, d0, a1, b1, c1, d1, ..., an-1, bn-1, cn-1, dn-1]
    % x = [x0, x1, ..., xn]
    % y_interp(i) = P_spline(x_interp(i)), i = 0 : length(x_interp) - 1
    % Be careful! Indexes in Matlab start from 1, not 0

    % TODO: Calculate y_interp using the Spline coefficients
    n = length(x) - 1;
    m = length(x_interp);
    y_interp = zeros(m, 1);

    for i = 1:m
        % Gasestește intervalul în care se află x_interp(i)
        ok = 0;

        for j = 1:n

            if x(j) <= x_interp(i) && x_interp(i) <= x(j + 1)
                % x_interp(i) se află în intervalul [x(j), x(j + 1)]
                index = 4 * (j - 1) + 1;
                d = x_interp(i) - x(j);
                % Calculăm valoarea spline-ului în acest interval
                y_interp(i) = coef(index) + coef(index + 1) * d + coef(index + 2) * d^2 + coef(index + 3) * d^3;
                ok = 1;
            end

            if ok == 1
                break;
            end

        end

    end

end
