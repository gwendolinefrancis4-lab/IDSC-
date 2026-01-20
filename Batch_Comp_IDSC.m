function SC = Batch_Comp_IDSC( sdir, sCont, n_class, n_obj, n_dist,n_theta, ...
								bTangent, bSmoothCont, bSimplecont, bReflect)

if ~exist('bSimplecont')	bSimplecont=1;		end
fprintf('Compute all shape context ........................\n\n');

load(sCont);		% get 'cont_all'
SC	= cell(n_class*n_obj,1);

% bReflect	= 0;

i_cur	= 0;
for iC=1:n_class
	for iO=1:n_obj
		
		%-Prepare mask
		fn	= [sdir i2s(iC,2) '_' i2s(iO,2) '.bmp'];
		im	= double(imread(fn));
		if bReflect
			im	= fliplr(im);
		end
		fprintf('%2d,%2d ', iC,iO);
		fg_mask	= double(im>.5);
		

		%-Compute SC
		tic;
		i_cur	= i_cur+1;
		cont	= cont_all{i_cur};
% 		if bReflect
% 			cont	= flipud(cont);
% 		end
		
		ifig	= -1;
		if bSimplecont
			[sc,V,E,dis_mat,ang_mat] = compu_contour_innerdist_SC( ...
											cont, fg_mask, ...
											n_dist, n_theta, bTangent, bSmoothCont,...
											ifig);
		else
			[sc,V,E,dis_mat,ang_mat] = compu_multi_contour_innerdist_SC( ...
											cont, fg_mask, ...
											n_dist, n_theta, bTangent, bSmoothCont,...
											ifig);
		end
		n_time		= toc;	
		fprintf('|V|=%4d,   time=%5.2f\n', size(V,1), n_time);

		SC{i_cur}	= sc;

		%-Demo
		if 0
			figure(432); clf; hold on;
			plot(V(:,1),V(:,2),'k-');
			disp_graph(V,E);
			keyboard;
			disp_schist(fg_mask,V,sc,n_dist,n_theta);			
		end
	end
end
