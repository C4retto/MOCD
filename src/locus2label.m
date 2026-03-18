function labels = locus2label(locus)
% O(n).

    N = length(locus);
    labels = zeros(1, N, 'int32');
    current_cluster = int32(1);
    path = zeros(1, N, 'int32');

    
    for i = 1:N
        if labels(i) == 0
            path_length = 1;
            path(path_length) = i;
            labels(i) = current_cluster;
            next = locus(i);
            
            while labels(next) == 0
                path_length = path_length + 1;
                path(path_length) = next;
                labels(next) = current_cluster;
                next = locus(next);
            end
            
            if labels(next) ~= current_cluster
                labels(path(1:path_length)) = labels(next);
            else
                current_cluster = current_cluster + 1;
            end
        end
    end
end