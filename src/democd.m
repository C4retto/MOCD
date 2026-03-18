function [outputs, best_modularity, runningtime] = democd(adjacency_matrix, node_num, node_degree, opts)

    opts = init(opts);
    popsize = opts.popsize;
    maxgen = opts.maxgen;
    pc = opts.pc; pc2 = opts.pc2;
    runningtime = NaN;
    best_modularity = NaN;
    
    if opts.ifTimeit; tic; end

    pop = initialization(adjacency_matrix, node_num, popsize);
    objvals = objfunc(pop, popsize, adjacency_matrix, node_degree);
    FrontV = NonDominateSort(objvals,0);
    CrowdD = CrowdDistance(objvals,FrontV);

    offspring = zeros(popsize,node_num);
    parents = zeros(2,node_num);


    for i = 1:maxgen
        MatingP = Mating(pop,FrontV,CrowdD);
        for indi = 1:2:size(MatingP,1)
            parents(1:2,:) = MatingP(indi:indi+1,:);
            offspring(indi:indi+1,:) = crossover(node_num,parents,pc,pc2);
        end
        pop = [pop;offspring];
        objvals = objfunc(pop, 2*popsize, adjacency_matrix, node_degree);
        [FrontV, MaxFront] = NonDominateSort(objvals,1);

        if i == maxgen
            % prepare for output
            fi = find(FrontV==1); fs = length(fi);
            outputs = zeros(2*popsize, node_num);
            parfor iii = 1:2*popsize
                outputs(iii,:) = locus2label(pop(iii,:));
            end
            temp_pop = pop(fi,:);
            parfor idx = 1:fs
                [~,temp_pop(idx,:)] = LocalSearch(adjacency_matrix, node_num, node_degree, temp_pop(idx,:));
            end
            outputs(fi,:) = temp_pop;
            if opts.ifTimeit; runningtime = toc; end
            if opts.display 
                m = size(outputs,1); modul = zeros(1,m);
                parfor ii = 1:m; modul(ii) = -modularity(adjacency_matrix, outputs(ii,:)); end
                best_modularity = max(modul); 
            end
            break
        elseif mod(i,10) == 0
            % do local search
            fi = find(FrontV==1); fs = length(fi);
            temp_pop = pop(fi,:);
            for idx = 1:fs
                [temp_pop(idx,:),~] = LocalSearch(adjacency_matrix, node_num, node_degree, temp_pop(idx,:));
            end
            pop(fi,:) = temp_pop;
            objvals(fi,:) = objfunc(temp_pop, fs, adjacency_matrix, node_degree);

        end

        CrowdD = CrowdDistance(objvals,FrontV);
        Next = zeros(1,popsize);
        NoN = numel(FrontV,FrontV<MaxFront);
        Next(1:NoN) = find(FrontV<MaxFront);
        Last = find(FrontV==MaxFront);
        [~,Rank] = sort(CrowdD(Last),'descend');
        Next(NoN+1:popsize) = Last(Rank(1:popsize-NoN));
        pop = pop(Next,:);
        FrontV = FrontV(Next);
        CrowdD = CrowdD(Next);
    end

end

function opts = init(opts)
    if ~isfield(opts,'popsize'); opts.popsize = 100; end
    if ~isfield(opts,'maxgen'); opts.maxgen = 100; end
    
    if ~isfield(opts,'pc'); opts.pc = 0.4; end
    if ~isfield(opts,'pc2'); opts.pc2 = 0.6; end

    if ~isfield(opts,'ifTimeit'); opts.ifTimeit = 1; end
    if ~isfield(opts,'display'); opts.display = 1; end
end
