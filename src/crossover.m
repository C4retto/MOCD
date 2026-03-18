function offspring = crossover(numVar,parents,pc,pc2)

    offspring = parents;
    
    leaf2 = ~ismember(1:numVar, parents(1,:));
    leaf3 = ~ismember(1:numVar, parents(2,:));

    ridx = (rand(1,numVar) <= pc);
    idx2 = ridx & leaf2 & ~leaf3;
    idx3 = ridx & ~leaf2 & leaf3;

    for i = 1:numVar
        if idx3(i) || idx3(parents(1,i)) || ((rand(1,1) <= pc2))
            offspring(1,i) = parents(2,i);
        end
        if idx2(i) || idx2(parents(2,i)) || ((rand(1,1) <= pc2))
            offspring(2,i) = parents(1,i);
        end
    end
end
