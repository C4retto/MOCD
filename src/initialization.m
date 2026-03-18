function pop = initialization(adjacency_matrix,node_num,popsize)
	SimMatrix = Tosim_matrix(adjacency_matrix,1);
	
	condCenterFlag = ones(1, node_num);
	condCenter = 1:node_num;
	maxCenterNum = sum(condCenterFlag);
	
	pop = zeros(popsize, node_num);
	for i = 1:popsize
		chosenNum = randi([2,floor(sqrt(node_num))],1);
		randIndex = randperm(maxCenterNum, chosenNum);
		centerFlag = false(1, node_num);
		centerFlag(condCenter(randIndex)) = true;

		[~, loc] = max(SimMatrix(:, centerFlag), [], 2);
		centerNodes = find(centerFlag);
		label = centerNodes(loc);
		
        for ii = centerNodes
            tempFlag = (label(1,:)==ii);
            temp = find(tempFlag);
            [~,pred] = minspantree(graph(-adjacency_matrix(tempFlag,tempFlag)),'Root',sum(tempFlag(1,1:ii)));
            pred(pred==0) = sum(tempFlag(1,1:ii));
            idxx = ~isnan(pred);
            pop(i,temp(idxx)) = temp(pred(idxx));

            for afdaf = temp(~idxx)
                pop(i,afdaf) = randsample(find(adjacency_matrix(afdaf,:)),1);
            end

            idx = adjacency_matrix(ii,:) & tempFlag;
            if sum(idx)<=1
                idx = adjacency_matrix(ii,:);
            end
            pop(i,ii) = randsample(find(idx),1);
        end
	end
end