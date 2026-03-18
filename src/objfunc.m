function Vals = objfunc(pop, popsize, adjacency_matrix, node_degree)

    Vals = zeros(popsize, 2);

    parfor i = 1:popsize
        val = objfun(adjacency_matrix, node_degree, locus2label(pop(i,:)));
        Vals(i, :) = val;
    end
end

function values = objfun(adj, degree, labels)
    % kkm & rc
    % O(m), m is the num of edges

    sum_v_in=0;
    sum_v_out=0;
    comm_num = 0;
    t=max(labels);
    for i=1:t
        index=find(labels==i);
        if ~isempty(index)
            comm_num = comm_num + 1;
            m=adj(index,index);
            edges_in=(sum(m, 'all')-sum(diag(m)))/2+sum(diag(m));
            edges_out=sum(degree(index))-edges_in*2;
            n=length(index);
            sum_v_in=edges_in/n+sum_v_in;
            sum_v_out=edges_out/n+sum_v_out;
        end
    end
    values(1)=2*(length(degree)-comm_num)-sum_v_in*2;
    values(2)=sum_v_out;

end