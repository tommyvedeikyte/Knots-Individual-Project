% We start with an n-by-4 matrix, PD notation, where 'n' is the number of
% crossings.
PD = input('Please input the PD encoding of the knot:');
n = size(PD,1);


%% This is the first pass.
labels = zeros([1,n]);   % Essentially, the rows of PD will be labeled 
% something from 1-n based on the order they appear uniquely when following
% the edges around the diagram, i.e. consecutively increasing edges.

% I will be using integer labels for the the crossings in Gauss code 
% exactly as was used for the edges in PD notation, so this will get
% confusing; be warned.


focal_edge1 = 1;  % edge '1' is the default starting point.
focal_edge2 = 2;
tracker = 0;   % 'tracker' keeps count of how many labels have been placed.
crossings_done = zeros(n,1); % keeps track of whether or not a crossing has
% been labeled yet; 0 on the same row as a crossing that hasn't been 
% labeled, and 1 conversely.

while tracker < n    % "while not all crossings have been labeled,"
    consideration = find_pair(focal_edge1,focal_edge2,PD); % the row of a
    % crossing to consider labeling.
    if crossings_done(consideration) == 0  % "if this crossing is unlabeled,"
        labels(tracker + 1) = consideration;  % '+1' is to shift the labels
        % appropriately such that 'tracker' can be used here.
        tracker = tracker + 1;
        crossings_done(consideration) = 1; 
    end
    focal_edge1 = focal_edge2;
    focal_edge2 = focal_edge2 + 1;
    if focal_edge1 == 2*n
        focal_edge2 = 1;
    end
end

% Now, we want to rearrange PD such that the crossings appear in the same
% order as it's corresponding rows appear in 'labels', so we are
% essentially relabeling the crossings of the PD from whatever was given to
% what is needed for the Gauss Code procedure.

PD_relabeled = zeros(size(PD)); %initialiser for the same PD, but with the rows 
% appearing in a different order such that rows 1-n match the necessary
% crossing labels of the imagined drawn-out knot.

for p = 1:n
    r = labels(p);
    PD_relabeled(p,:) = PD(r,:);
end

%% This is the second pass.
% The final Gauss code is a list of 2n numbers, since each crossing must be
% met twice.
final_labels = zeros([1,2*n]);
focal_edge1 = 1;  % edge '1' is the default starting point.
focal_edge2 = 2;
tracker = 1;   % 'tracker' keeps count of how many times a crossing has
% been met.

while tracker <= 2*n    % "while not all crossings have been met,"
    crossing = find_pair(focal_edge1,focal_edge2,PD_relabeled); % the row
    % of a crossing met next.
    s = sign([focal_edge1 ; focal_edge2],crossing,PD_relabeled);
    if s == 0
        crossing = -crossing;
    end
    final_labels(tracker) = crossing;
    tracker = tracker + 1;
    focal_edge1 = focal_edge2;
    focal_edge2 = focal_edge2 + 1;
    if focal_edge1 == 2*n
        focal_edge2 = 1;
    end
end

disp("This is the Gauss Code representation of your knot:")
disp(final_labels)


%%

function row = find_pair(a,b,PD)
n = size(PD,1);  % 'n' is number of rows PD has (i.e. no. crossings).
possible_r = zeros(2,1); % initialiser for the row indices of the crossings
% where 'a' turns up.
possibilities = zeros(2,4); % initialiser for the written-out two rows in
% PD that 'a' is in.
i = 1; % initialiser for the row indices of 'possibilities' and 
% 'possible_r' to step through.

    for k = 1:n  % "going through each row in PD,"
        if size(find(a == PD(k,:)),2) ~= 0  % "if 'a' is in row 'k' of PD,"
            possible_r(i) = k;
            possibilities(i,:) = PD(k,:);
            i = i+1;
        end
    end
    for u  = 1:2
        if size(find(b == possibilities(u,:)),2) ~= 0 % "if 'b' is in row
            % 'u' of 'possibilities',"
            row = possible_r(u); % "then 'b' this corresponds to the row
            % 'u' in 'possible_r', whose element in that row is the
            % corresponding row 'b' is in in PD."
        end
    end
end



function s = sign(edges,row,PD) % edges is a 2-by-1 vector.
% s = 1 shall denote positive (cross over in Gauss), s = 0 shall denote
% negative (cross under in Gauss)
crossing = PD(row,:);
s = 1;
% The below checks if it is an under-crossing, and leaves s=1 if there is
% no evidence that it is, in fact, an under-crossing.
% PD notation is always encoded starting at an edge leading into an
% under-crossing
if edges(1) == crossing(1)
    s = 0;
end
if edges(2) == crossing(1)
    s = 0;
end

end


%% Test cases:
% trefoil = [1 5 2 4;3 1 4 6;5 3 6 2]
% should get Gauss Code:
% [-1 2 -3 1 -2 3]

% 5_2 knot:
% [1,5,2,4 ; 3,9,4,8 ; 5,1,6,10 ; 7,3,8,2 ; 9,7,10,6]
% should get Gauss Code:
% [1, -2, 3, -1, 4, -5, 2, -3, 5, -4]

% 7_3 knot:
% [1,9,2,8 ; 3,11,4,10 ; 5,1,6,14 ; 7,13,8,12 ; 9,3,10,2 ; 11,5,12,4 ; 13,7,14,6]
% should get Gauss Code:
% [1, -2, 3, -4, 5, -6, 7, -1, 2, -3, 4, -7, 6, -5]
