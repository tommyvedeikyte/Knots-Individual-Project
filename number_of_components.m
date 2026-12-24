PD = input(['For which link would you like to find out the number of ' ...
    'components it contains? ']);
n = size(PD,1);

counter = 0; % initialiser for the counter for the number of components.
first = 1; % start at the edge with label 1, by convention.
finish = 0; % here just so the while loop starts.
label_ranges = zeros(n,2); % initialiser for the end labels of each
% component; there cannot be more components than there are crossings, when
% represented by PD notation (here we are assuming that every component
% crosses something, at least, since PD notation is denoted by its crossings).
i = 1; %initialiser for the row index of 'label_ranges'.

while finish ~= 2*n  % "until all label pairings have been considered,"
    [row,~] = find(first == PD); % 'row' is 2-by-1, or 1-by-1 if Reid. I.
    b = find_opposite_edge(first,PD(row,:)); % 'b' is 2-by-1.
    finish = max(b); % the start edge of a component always connects
    % to the end edge of a component, which is the greatest label in that
    % component.
    label_ranges(i,:) = [first, finish];
    i = i+1;
    first = finish + 1;
    counter = counter + 1;
end

if counter == 1
    disp("Your link is a knot, so there is only one component!")
else
    disp("Your link is made up of " + counter + " components!")
    for r = 1:counter  % label_ranges has 'counter' rows since it has the
        % same number of rows as there are components.
        disp("Component " + r + " has labels in the range " + ...
        label_ranges(r,1) + " to " + label_ranges(r,2) + ".")
    end
end


function b = find_opposite_edge(a,rows_written) % if 'a' is in an even
% column, this function finds 'b' which is in the other even column, and
% vice versa for odd.
% 'row-written' is either 2-by-4, or 1-by-4 if Reid. I applies (i.e. two
% row indices or just one).
% Normally if an edge is in an even column in one row it is in an odd
% column in the other row, but this does not apply for Reid. II.

b = zeros([2,1]); % initialiser for b.
i = 1; % initialiser for the indices of b.

if size(rows_written,1) == 1  % for Reid. I.
    for c = 1:4

        consider = rows_written(c);
        if consider ~= a
            b(i) = consider;
            i = i+1;
        end
    end
else % for all others.
    for k = 1:2
        single_row = rows_written(k,:);
        col = find(a == single_row);
        if col == 1  % if a is in odd/even column, then b(i) is in the
            % other odd/even column in this row.
            b(i) = single_row(3);
        elseif col == 2
            b(i) = single_row(4);
        elseif col == 3
            b(i) = single_row(1);
        else
            b(i) = single_row(2);
        end
        i = i+1;
    end
end
end



%% Test cases
% knot 5_2
% [1,5,2,4 ; 3,9,4,8 ; 5,1,6,10 ; 7,3,8,2 ; 9,7,10,6]

% knot 8_1
% [1,9,2,8 ; 3,7,4,6 ; 5,12,6,13 ; 7,3,8,2 ; 9,1,10,16 ; 11,15,12,14 ; 13,4,14,5 ; 15,11,16,10]

% L5a1{1}
% [8, 2, 9, 1 ; 10, 7, 5, 8 ; 4, 10, 1, 9 ; 2, 5, 3, 6 ; 6, 3, 7, 4]

% L8a1{0}
% [6, 1, 7, 2 ; 14, 7, 15, 8 ; 4, 15, 1, 16 ; 12, 10, 13, 9 ; 8, 4, 9, 3 ; 10, 5, 11, 6 ; 16, 11, 5, 12 ; 2, 14, 3, 13]

% L6n1{1,1}
% [6, 2, 7, 1 ; 12, 6, 9, 5 ; 4, 9, 1, 10 ; 7, 11, 8, 10 ; 3, 5, 4, 8 ; 11, 2, 12, 3]

% L7a1{0}
% [6, 1, 7, 2 ; 12, 7, 13, 8 ; 4, 13, 1, 14 ; 10, 6, 11, 5 ; 8, 4, 9, 3 ; 14, 10, 5, 9 ; 2, 12, 3, 11]


