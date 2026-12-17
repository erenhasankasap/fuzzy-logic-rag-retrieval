% Columns follow the input order in the supplied Mamdani model.
fis = readfis(fullfile(fileparts(mfilename('fullpath')), 'RAG_Mamdani_Draft.fis'));
scenario = ["Low relevance"; "High relevance"; "Low reliability"; ...
            "High reliability"; "Low keyword similarity"];
inputs = [0.1 0.1 0.1
          0.9 0.9 0.9
          0.8 0.7 0.1
          0.8 0.7 0.9
          0.9 0.1 0.9];
score = evalfis(fis, inputs);
assert(all(isfinite(score) & score >= 0 & score <= 100));
disp(table(scenario, inputs(:,1), inputs(:,2), inputs(:,3), score, ...
    'VariableNames', {'Scenario','SemanticSimilarity','KeywordSimilarity','SourceReliability','RelevanceScore'}));
