%plot key
% 'bilat_RSComplex.nii';
% 'bilat_ba2930.nii';
% 'bilat_hippo.nii';
% 'rbilat_NAcc.nii';
% 'rbilat_caudate.nii';
% 'rbilat_putamen.nii'

cd('C:\Users\giova\GaTech Dropbox\CoS\Psychology\MAP_Lab\Studies_ONGOING\COSPAL_Timecourses\grp_indiv_timecourses')

sub_id = {'s01','s02','s03','s05','s07','s09','s10','s11','s12','s13','s14','s15','s17','s18','s19','s20','s21','s22','s23','s24'};

for s = 1:length(sub_id)
    
    load([sub_id{s} '_early_late_TC'])

for i = 1:length(subjects_tc.clusters)
    
   %early-late means per individual/subject (not group means)
   %to know which # [cell] is e.g. ol_new_early and which # is ol_new_late you need to look at the model file  
   %-for early_late - the names order specifies which order the conditions are modeled in
   %in other words, it tells us the order number of ol, nol...etc
 
   indiv_mean_new_ol_early{s}{i} = (subjects_tc.clusters{1,i}(:,3));
   indiv_mean_new_ol_late{s}{i} = (subjects_tc.clusters{1,i}(:,4));
   
   indiv_mean_new_nol_early{s}{i} = (subjects_tc.clusters{1,i}(:,1)); 
   indiv_mean_new_nol_late{s}{i} = (subjects_tc.clusters{1,i}(:,2));
     
end
end

%% new_nol early
%GROUP MEAN (opposed to individual mean)
nolearly_roi1 = [];
nolearly_roi2 = [];
nolearly_roi3 = [];
nolearly_roi4 = [];
nolearly_roi5 = [];
nolearly_roi6 = [];

for sub = 1:length(indiv_mean_new_nol_early)
    nolearly_roi1 = [nolearly_roi1 indiv_mean_new_nol_early{sub}{1}];
    nolearly_roi2 = [nolearly_roi2 indiv_mean_new_nol_early{sub}{2}];
    nolearly_roi3 = [nolearly_roi3 indiv_mean_new_nol_early{sub}{3}];
    nolearly_roi4 = [nolearly_roi4 indiv_mean_new_nol_early{sub}{4}];
    nolearly_roi5 = [nolearly_roi5 indiv_mean_new_nol_early{sub}{5}];
    nolearly_roi6 = [nolearly_roi6 indiv_mean_new_nol_early{sub}{6}];
                 
end

%% new_nol_late
% GROUP MEAN (opposed to individual mean)
nollate_roi1 = [];
nollate_roi2 = [];
nollate_roi3 = [];
nollate_roi4 = [];
nollate_roi5 = [];
nollate_roi6 = [];

for sub = 1:length(indiv_mean_new_nol_late)
    nollate_roi1 = [nollate_roi1 indiv_mean_new_nol_late{sub}{1}];
    nollate_roi2 = [nollate_roi2 indiv_mean_new_nol_late{sub}{2}];
    nollate_roi3 = [nollate_roi3 indiv_mean_new_nol_late{sub}{3}];
    nollate_roi4 = [nollate_roi4 indiv_mean_new_nol_late{sub}{4}];
    nollate_roi5 = [nollate_roi5 indiv_mean_new_nol_late{sub}{5}];
    nollate_roi6 = [nollate_roi6 indiv_mean_new_nol_late{sub}{6}];
                 
end

%% new ol early
olearly_roi1 = [];
olearly_roi2 = [];
olearly_roi3 = [];
olearly_roi4 = [];
olearly_roi5 = [];
olearly_roi6 = [];

for sub = 1:length(indiv_mean_new_ol_early)
    olearly_roi1 = [olearly_roi1 indiv_mean_new_ol_early{sub}{1}];
    olearly_roi2 = [olearly_roi2 indiv_mean_new_ol_early{sub}{2}];
    olearly_roi3 = [olearly_roi3 indiv_mean_new_ol_early{sub}{3}];
    olearly_roi4 = [olearly_roi4 indiv_mean_new_ol_early{sub}{4}];
    olearly_roi5 = [olearly_roi5 indiv_mean_new_ol_early{sub}{5}];
    olearly_roi6 = [olearly_roi6 indiv_mean_new_ol_early{sub}{6}];
                 
end


%% new ol late

ollate_roi1 = [];
ollate_roi2 = [];
ollate_roi3 = [];
ollate_roi4 = [];
ollate_roi5 = [];
ollate_roi6 = [];

for sub = 1:length(indiv_mean_new_ol_late)
    ollate_roi1 = [ollate_roi1 indiv_mean_new_ol_late{sub}{1}];
    ollate_roi2 = [ollate_roi2 indiv_mean_new_ol_late{sub}{2}];
    ollate_roi3 = [ollate_roi3 indiv_mean_new_ol_late{sub}{3}];
    ollate_roi4 = [ollate_roi4 indiv_mean_new_ol_late{sub}{4}];
    ollate_roi5 = [ollate_roi5 indiv_mean_new_ol_late{sub}{5}];
    ollate_roi6 = [ollate_roi6 indiv_mean_new_ol_late{sub}{6}];
                 
end

%% calculate timecourse differences from early to late! (late values minus early values for each timepoint)

nol_earlylate_diff_roi1 = nollate_roi1-nolearly_roi1;
nol_earlylate_diff_roi2 = nollate_roi2-nolearly_roi2;
nol_earlylate_diff_roi3 = nollate_roi3-nolearly_roi3;
nol_earlylate_diff_roi4 = nollate_roi4-nolearly_roi4;
nol_earlylate_diff_roi5 = nollate_roi5-nolearly_roi5;
nol_earlylate_diff_roi6 = nollate_roi6-nolearly_roi6;

ol_earlylate_diff_roi1 = ollate_roi1-olearly_roi1;
ol_earlylate_diff_roi2 = ollate_roi2-olearly_roi2;
ol_earlylate_diff_roi3 = ollate_roi3-olearly_roi3;
ol_earlylate_diff_roi4 = ollate_roi4-olearly_roi4;
ol_earlylate_diff_roi5 = ollate_roi5-olearly_roi5;
ol_earlylate_diff_roi6 = ollate_roi6-olearly_roi6;


%% calculate averages of the timecourse differences from early to late
res.grp_mean_roi1_new_nol_diff = mean(nol_earlylate_diff_roi1'); % note the ' "transposes" the roi1 matrix - this changes whether we averaged within column vs rows
res.grp_stderr_roi1_new_nol_diff = std(nol_earlylate_diff_roi1')/sqrt(length(indiv_mean_new_nol_late));
res.grp_mean_roi2_new_nol_diff = mean(nol_earlylate_diff_roi2'); 
res.grp_stderr_roi2_new_nol_diff = std(nol_earlylate_diff_roi2')/sqrt(length(indiv_mean_new_nol_late));
res.grp_mean_roi3_new_nol_diff = mean(nol_earlylate_diff_roi3'); 
res.grp_stderr_roi3_new_nol_diff = std(nol_earlylate_diff_roi3')/sqrt(length(indiv_mean_new_nol_late));
res.grp_mean_roi4_new_nol_diff = mean(nol_earlylate_diff_roi4'); 
res.grp_stderr_roi4_new_nol_diff = std(nol_earlylate_diff_roi4')/sqrt(length(indiv_mean_new_nol_late));
res.grp_mean_roi5_new_nol_diff = mean(nol_earlylate_diff_roi5'); 
res.grp_stderr_roi5_new_nol_diff = std(nol_earlylate_diff_roi5')/sqrt(length(indiv_mean_new_nol_late));
res.grp_mean_roi6_new_nol_diff = mean(nol_earlylate_diff_roi6'); 
res.grp_stderr_roi6_new_nol_diff = std(nol_earlylate_diff_roi6')/sqrt(length(indiv_mean_new_nol_late));


res.grp_mean_roi1_new_ol_diff = mean(ol_earlylate_diff_roi1'); % note the ' "transposes" the roi1 matrix - this changes whether we averaged within column vs rows
res.grp_stderr_roi1_new_ol_diff = std(ol_earlylate_diff_roi1')/sqrt(length(indiv_mean_new_nol_late));
res.grp_mean_roi2_new_ol_diff = mean(ol_earlylate_diff_roi2'); 
res.grp_stderr_roi2_new_ol_diff = std(ol_earlylate_diff_roi2')/sqrt(length(indiv_mean_new_nol_late));
res.grp_mean_roi3_new_ol_diff = mean(ol_earlylate_diff_roi3'); 
res.grp_stderr_roi3_new_ol_diff = std(ol_earlylate_diff_roi3')/sqrt(length(indiv_mean_new_nol_late));
res.grp_mean_roi4_new_ol_diff = mean(ol_earlylate_diff_roi4'); 
res.grp_stderr_roi4_new_ol_diff = std(ol_earlylate_diff_roi4')/sqrt(length(indiv_mean_new_nol_late));
res.grp_mean_roi5_new_ol_diff = mean(ol_earlylate_diff_roi5'); 
res.grp_stderr_roi5_new_ol_diff = std(ol_earlylate_diff_roi5')/sqrt(length(indiv_mean_new_nol_late));
res.grp_mean_roi6_new_ol_diff = mean(ol_earlylate_diff_roi6'); 
res.grp_stderr_roi6_new_ol_diff = std(ol_earlylate_diff_roi6')/sqrt(length(indiv_mean_new_nol_late));

%% plot grp mean timecourses early-late

% new_ol_early 'Color',[116,196,118])light green
% new_ol_late 'Color',[44,127,184]) dark blue-ish
% new_nol_early 'Color',[254,204,92]) light orange
% new_nol_late 'Color',[189,0,38]) dark red
%errorbar(res.grp_mean_roi2_new_nol,res.grp_stderr_roi2_new_nol,'Color',[0.4660 0.6740 0.1880],'LineWidth', 2)

%%%%%%%%%%%%%%%%%%%%
%% ALL TCS

    %color code
    %[0.498 0 1] violet
    %[0.5 0 0.5]  purple
    %[0.471 0.318 0.663] dark purple
    %'Color',[0.8 0.3333 0] burnt orange
    
 %% OL
    
 %Difference from early to late - NEW OL RSC vs RSComplex vs Hippocampus  (SfN)

figure
 hold on
   
   %plot with error bars
   errorbar(res.grp_mean_roi3_new_ol_diff,res.grp_stderr_roi3_new_ol_diff,'Color',[0.8500, 0.3250, 0.0980], 'LineWidth', 2) %burnt orange 
   errorbar(res.grp_mean_roi2_new_ol_diff,res.grp_stderr_roi2_new_ol_diff,'Color',[0.75, 0 0.75], 'LineWidth', 2) %violet
   errorbar(res.grp_mean_roi1_new_ol_diff,res.grp_stderr_roi1_new_ol_diff,'Color',[0, 0.4470, 0.7410], 'LineWidth', 2) %Klein blue 
    
   xticks([0:1:15]) %tickmarks for the TRs
   legend('Hippocampus','RSC','RSComplex','Location','eastoutside')
   title('Late-Early, New OL RSC vs RSComplex vs HC')
   hold off
   
 %%%%%%%%%%%%%%%%%%%%
 %% NOL
    
 %Difference from early to late - NEW NOL RSC vs RSComplex vs Hippocampus  (SfN)

figure
 hold on
   
   %plot with error bars
   errorbar(res.grp_mean_roi3_new_nol_diff,res.grp_stderr_roi3_new_nol_diff,'Color',[0.8500, 0.3250, 0.0980], 'LineWidth', 2) %burnt orange 
   errorbar(res.grp_mean_roi2_new_nol_diff,res.grp_stderr_roi2_new_nol_diff,'Color',[0.75, 0 0.75], 'LineWidth', 2) %violet
   errorbar(res.grp_mean_roi1_new_nol_diff,res.grp_stderr_roi1_new_nol_diff,'Color',[0, 0.4470, 0.7410], 'LineWidth', 2) %Klein blue 
    
   xticks([0:1:15]) %tickmarks for the TRs
   legend('Hippocampus','RSC','RSComplex','Location','eastoutside')
   title('Late-Early, New NOL RSC vs RSComplex vs HC')
   hold off
   
 

%% timecourse learning correlations
% this is a bit like functional connectivity: how does the CHANGE in
% timecourse from early to late in one ROI predict the change in the
% timecourse from early to late in another ROI?

%for example, does a drop in activity from early to late in the beginning
%of the maze predict increase activity in RSC? When?


OL_hippopredicingRSC = corr(ol_earlylate_diff_roi3',ol_earlylate_diff_roi2');
OL_hippopredicingRSC_early = corr(olearly_roi3',olearly_roi2');
OL_hippopredicingRSC_late = corr(ollate_roi3',ollate_roi2');
OL_hippopredicingRSComplex = corr(ol_earlylate_diff_roi3',ol_earlylate_diff_roi1');
OL_hippopredicingRSComplex_early = corr(olearly_roi3',olearly_roi1');
OL_hippopredicingRSComplex_late = corr(ollate_roi3',ollate_roi1');

OL_RSCpredicingRSComplex_early = corr(olearly_roi2',olearly_roi1');
OL_RSCpredicingRSComplex_late = corr(ollate_roi2',ollate_roi1');

%NOL_hippopredicingRSC = corr(nol_earlylate_diff_roi3',nol_earlylate_diff_roi2');
%NOL_hippopredicingRSComplex = corr(nol_earlylate_diff_roi3',nol_earlylate_diff_roi1');

NOL_hippopredicingRSC = corr(nol_earlylate_diff_roi3',nol_earlylate_diff_roi2');
NOL_hippopredicingRSC_early = corr(nolearly_roi3',nolearly_roi2');
NOL_hippopredicingRSC_late = corr(nollate_roi3',nollate_roi2');
NOL_hippopredicingRSComplex = corr(nol_earlylate_diff_roi3',nol_earlylate_diff_roi1');
NOL_hippopredicingRSComplex_early = corr(nolearly_roi3',nolearly_roi1');
NOL_hippopredicingRSComplex_late = corr(nollate_roi3',nollate_roi1');

NOL_RSCpredicingRSComplex_early = corr(nolearly_roi2',nolearly_roi1');
NOL_RSCpredicingRSComplex_late = corr(nollate_roi2',nollate_roi1');


figure
 hold on
   
   %plot with error bars
   imagesc(OL_hippopredicingRSC_early)
   colorbar
      
   title('New OL HC Early correlated with RSC Early')
  hold off

  figure
 hold on
   
   %plot with error bars
   imagesc(OL_hippopredicingRSC_late)
   colorbar
      
   title('New OL HC Late correlated with RSC Late')
  hold off


figure
 hold on
   
   %plot with error bars
   imagesc(OL_hippopredicingRSComplex_early)
   colorbar
      
   title('New OL HC Early correlated with RSComplex Early')
  hold off

  figure
 hold on
   
   %plot with error bars
   imagesc(OL_hippopredicingRSComplex_late)
   colorbar
      
   title('New OL HC Late correlated with RSComplex Late')
  hold off

figure
 hold on
   
   %plot with error bars
   imagesc(OL_RSCpredicingRSComplex_early)
   colorbar
      
   title('New OL RSC Early correlated with RSComplex Early')
  hold off

  figure
 hold on
   
   %plot with error bars
   imagesc(OL_RSCpredicingRSComplex_late)
   colorbar
      
   title('New OL RSC Late correlated with RSComplex Late')
  hold off


   
%% ========================================================================
%  STATISTICAL TESTING FOR FIGURE 3A (EARLY vs. LATE & TEMPORAL ASYMMETRY)
%  Matrix orientation matches script: ROWS = HC (roi3), COLS = RSC/RSComplex
% =========================================================================
rng(42); % for reproducibility
nPerm = 10000;

% TR windows matching manuscript RSA definitions (shifted +2 TRs for BOLD lag)
cueTRs  = 3:6;
midTRs  = 8:10;   % 1st Hallway (8:9) + 2nd Hallway (9:10)
goalTRs = 11:15;

% Define ROI pairs to test: {Name, Early_HC, Late_HC, Early_Cortical, Late_Cortical}
pairs = {
    'HC_vs_RSC',       olearly_roi3', ollate_roi3', olearly_roi2', ollate_roi2';
    'HC_vs_RSComplex', olearly_roi3', ollate_roi3', olearly_roi1', ollate_roi1'
};

stats_fig3A = struct();

for pIdx = 1:size(pairs, 1)
    pairName = pairs{pIdx, 1};
    HC_e = pairs{pIdx, 2}; % [nSubj x nTR]
    HC_l = pairs{pIdx, 3};
    CX_e = pairs{pIdx, 4}; % Cortical ROI (RSC or RSComplex)
    CX_l = pairs{pIdx, 5};
    
    [nSubj, nTR] = size(HC_e);
    
    % --- 1. Observed Fisher-z matrices (Rows = HC, Cols = RSC/RSComplex) ---
    R_e = corr(HC_e, CX_e);
    R_l = corr(HC_l, CX_l);
    Z_e = atanh(max(min(R_e, 0.9999), -0.9999));
    Z_l = atanh(max(min(R_l, 0.9999), -0.9999));
    Z_diff_obs = Z_l - Z_e;
    
    % --- 2. Early vs. Late within-subject permutation distribution ---
    Z_diff_perm = zeros(nTR, nTR, nPerm);
    for k = 1:nPerm
        swap = rand(nSubj, 1) > 0.5;
        hc_e_p = HC_e; hc_l_p = HC_l;
        cx_e_p = CX_e; cx_l_p = CX_l;
        
        % Swap Early & Late together for selected subjects
        hc_e_p(swap, :) = HC_l(swap, :);  hc_l_p(swap, :) = HC_e(swap, :);
        cx_e_p(swap, :) = CX_l(swap, :);  cx_l_p(swap, :) = CX_e(swap, :);
        
        r_ep = corr(hc_e_p, cx_e_p);
        r_lp = corr(hc_l_p, cx_l_p);
        Z_diff_perm(:, :, k) = atanh(max(min(r_lp, 0.9999), -0.9999)) - ...
                               atanh(max(min(r_ep, 0.9999), -0.9999));
    end
    
    % --- 3. A priori window tests (Late - Early) ---
    % (a) Cortical Midroute (cols) -> HC Goal (rows)
    obs_mid2goal  = mean(Z_diff_obs(goalTRs, midTRs), 'all');
    perm_mid2goal = squeeze(mean(Z_diff_perm(goalTRs, midTRs, :), [1 2]));
    p_mid2goal    = (sum(abs(perm_mid2goal) >= abs(obs_mid2goal)) + 1) / (nPerm + 1);
    
    % (b) Midroute Synchronization: Cortical Midroute (cols) <-> HC Midroute (rows)
    obs_mid2mid  = mean(Z_diff_obs(midTRs, midTRs), 'all');
    perm_mid2mid = squeeze(mean(Z_diff_perm(midTRs, midTRs, :), [1 2]));
    p_mid2mid    = (sum(abs(perm_mid2mid) >= abs(obs_mid2mid)) + 1) / (nPerm + 1);
    
    % --- 4. Late Temporal Asymmetry: CX(mid)->HC(goal) vs HC(mid)->CX(goal) ---
    % Z-score each TR across subjects so ROI swapping is scale-invariant
    HC_lz = zscore(HC_l, 0, 1);
    CX_lz = zscore(CX_l, 0, 1);
    
    obs_asym = mean(Z_l(goalTRs, midTRs), 'all') - mean(Z_l(midTRs, goalTRs), 'all');
    perm_asym = zeros(nPerm, 1);
    for k = 1:nPerm
        swap = rand(nSubj, 1) > 0.5;
        A = HC_lz; B = CX_lz;
        A(swap, :) = CX_lz(swap, :);
        B(swap, :) = HC_lz(swap, :);
        
        zp = atanh(max(min(corr(A, B), 0.9999), -0.9999));
        perm_asym(k) = mean(zp(goalTRs, midTRs), 'all') - mean(zp(midTRs, goalTRs), 'all');
    end
    p_asym = (sum(abs(perm_asym) >= abs(obs_asym)) + 1) / (nPerm + 1);
    
    % --- 5. Full 15x15 2D Cluster-Based Permutation (Late - Early) ---
    % Standardize each cell using its permutation SD
    perm_sd    = std(Z_diff_perm, 0, 3);
    Zmap_obs   = Z_diff_obs ./ perm_sd;
    Zmap_perm  = Z_diff_perm ./ perm_sd;
    
    cThresh = 1.96; % cluster-forming threshold (two-tailed p < .05)
    maxPosMass = zeros(nPerm, 1);
    maxNegMass = zeros(nPerm, 1);
    
    for k = 1:nPerm
        zm = Zmap_perm(:, :, k);
        
        ccPos = bwconncomp(zm > cThresh, 4);
        if ccPos.NumObjects > 0
            maxPosMass(k) = max(cellfun(@(idx) sum(zm(idx)), ccPos.PixelIdxList));
        end
        
        ccNeg = bwconncomp(zm < -cThresh, 4);
        if ccNeg.NumObjects > 0
            maxNegMass(k) = max(cellfun(@(idx) sum(abs(zm(idx))), ccNeg.PixelIdxList));
        end
    end
    
    % Evaluate observed positive & negative clusters (two-tailed: p_cluster * 2)
    ccObsPos = bwconncomp(Zmap_obs > cThresh, 4);
    posP = arrayfun(@(i) min(1, 2 * (sum(maxPosMass >= sum(Zmap_obs(ccObsPos.PixelIdxList{i}))) + 1) / (nPerm + 1)), ...
                    1:ccObsPos.NumObjects);
                
    ccObsNeg = bwconncomp(Zmap_obs < -cThresh, 4);
    negP = arrayfun(@(i) min(1, 2 * (sum(maxNegMass >= sum(abs(Zmap_obs(ccObsNeg.PixelIdxList{i})))) + 1) / (nPerm + 1)), ...
                    1:ccObsNeg.NumObjects);
    
    % Build binary significance masks (p_cluster < .05) for optional contour overlay
    sigPosMask = false(nTR, nTR);
    for i = find(posP < 0.05), sigPosMask(ccObsPos.PixelIdxList{i}) = true; end
    sigNegMask = false(nTR, nTR);
    for i = find(negP < 0.05), sigNegMask(ccObsNeg.PixelIdxList{i}) = true; end
    
    % Store & print summary
    stats_fig3A.(pairName) = struct( ...
        'r_early_mid2goal', tanh(mean(Z_e(goalTRs, midTRs), 'all')), ...
        'r_late_mid2goal',  tanh(mean(Z_l(goalTRs, midTRs), 'all')), ...
        'dZ_mid2goal', obs_mid2goal, 'p_mid2goal', p_mid2goal, ...
        'r_early_mid2mid',  tanh(mean(Z_e(midTRs, midTRs), 'all')), ...
        'r_late_mid2mid',   tanh(mean(Z_l(midTRs, midTRs), 'all')), ...
        'dZ_mid2mid', obs_mid2mid, 'p_mid2mid', p_mid2mid, ...
        'dZ_asym_late', obs_asym, 'p_asym_late', p_asym, ...
        'posCluster_p', posP, 'negCluster_p', negP, ...
        'sigPosMask', sigPosMask, 'sigNegMask', sigNegMask);
    
    fprintf('\n=== %s ===\n', pairName);
    fprintf('Midroute->HC Goal shift: r_early=%.2f -> r_late=%.2f (dZ=%.2f, p=%.4f)\n', ...
            tanh(mean(Z_e(goalTRs, midTRs), 'all')), tanh(mean(Z_l(goalTRs, midTRs), 'all')), obs_mid2goal, p_mid2goal);
    fprintf('Midroute Sync shift:     r_early=%.2f -> r_late=%.2f (dZ=%.2f, p=%.4f)\n', ...
            tanh(mean(Z_e(midTRs, midTRs), 'all')), tanh(mean(Z_l(midTRs, midTRs), 'all')), obs_mid2mid, p_mid2mid);
    fprintf('Late Asymmetry:          dZ=%.2f, p=%.4f\n', obs_asym, p_asym);
    fprintf('2D Cluster p-vals (+):   %s\n', mat2str(posP, 4));
    fprintf('2D Cluster p-vals (-):   %s\n', mat2str(negP, 4));
end

% Optional contour overlay on Figure 3A: If any 2D clusters reach $p < .05$, you can draw a clean outline directly on your existing imagesc plots with:
%hold on;
%contour(stats_fig3A.HC_vs_RSC.sigNegMask, [0.5 0.5], 'w', 'LineWidth', 1.5);
%contour(stats_fig3A.HC_vs_RSC.sigPosMask, [0.5 0.5], 'k', 'LineWidth', 1.5);


%Suggested Reporting Language (Methods & Results)Methods: "To test learning-related shifts in cross-temporal coupling, across-subject Pearson correlation matrices were Fisher $r$-to-$z$ transformed and compared between Early and Late learning using within-subject label-swap permutation tests (10,000 iterations), evaluated both within a priori route-stage windows (Midroute TRs 8–10; Goal TRs 11–15) and across the full $15 \times 15$ matrix using 2D cluster-based permutation correction (cluster-forming threshold $\vert{}z\vert{} > 1.96$, two-tailed $p_{\text{cluster}} < .05$). Temporal asymmetry in Late learning was evaluated via within-subject ROI-label swap permutations on z-scored timecourses."Results: Report the exact mean $r_{\text{early}} \rightarrow r_{\text{late}}$, $\Delta z$, and permutation $p$-values printed in the MATLAB console for both HC_vs_RSC and HC_vs_RSComplex, plus the $p_{\text{cluster}}$ values for any significant 2D clusters.
%%

 save('group_timecourses_early-late','res')
 save('indiv_timecourses_early-late','indiv_mean_new_ol_early','indiv_mean_new_nol_early','indiv_mean_new_ol_late','indiv_mean_new_nol_late')
   
   a=[];


