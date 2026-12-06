function A = maat_read(file, nHeader, usecols)
%MAAT_READ  Read a numeric CSV file of the data set.
%
%   A = MAAT_READ(file)              no header line
%   A = MAAT_READ(file, nHeader)     skip nHeader text lines
%   A = MAAT_READ(file, nHeader, usecols)   keep only the listed columns
if nargin < 2, nHeader = 0; end
A = readmatrix(file, 'NumHeaderLines', nHeader, 'Delimiter', ',');
if nargin >= 3, A = A(:, usecols); end
A = A(~all(isnan(A), 2), :);
end
