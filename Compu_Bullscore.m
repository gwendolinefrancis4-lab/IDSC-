function bull_score = Compu_Bullscore(dismat, n_class, n_obj, n_bull, labels)

[sorted_dist, sorted_idx]	= sort(dismat,2);
bull_label	= labels(sorted_idx(:,1:n_bull));
true_label	= repmat(labels', 1, n_bull);
num_match	= sum(bull_label==true_label,2);
bull_score	= sum(num_match)/(n_class*n_obj*n_obj);
