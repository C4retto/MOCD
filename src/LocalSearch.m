function [locus_best, label] = LocalSearch(adjacency_matrix, node_num, node_degree, locus)
	locus_best = locus;
	label = locus2label(locus);
	shuffle = randperm(node_num);
	for n = shuffle
		condLabel = unique(label(adjacency_matrix(n,:)));
		temp = label;
		maxDeltaQ = 0;
		maxlabel = label(n);
		for c = condLabel
			temp(n) = c;
			if temp(n) ~= label(n)
				deltaQ = DeltaModularity(adjacency_matrix,node_degree,n,label,temp);
				if deltaQ > maxDeltaQ
					maxDeltaQ = deltaQ;
					maxlabel = c;
				end
			end
		end
		if maxDeltaQ > 0
			locus_best(n) = randsample(find(adjacency_matrix(n,:) & label==maxlabel),1);  
			label(n) = maxlabel;
		end
	end
end
