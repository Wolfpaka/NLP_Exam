
A description of what each of the six files in the "src" does

| Folder/File | Description |
| :--- | :--- |
|Step 1 - AI_evaluating_texts_v7.ipynb|LLMs rate texts on their average implicitness and abstractness and saves these ratings to .../data|
|Step 2 - Avoiding_unbalanced_class.ipynb|Removes random ratings from A2 to C1 to ensure every class A2 to C2 has 69 ratings. Should've done this before step 1...|
|Step 3 - data_investigation_v2.ipynb |Creates a plot that shows how the LLM have rated each text within each CEFR and the mean for each CEFR |
|Step 4 - spearman rank correlation and Within-level inter-model agreement.ipynb|(1) Tests the spearman correlation between LLM predictors and CEFR level (2) tests whether LLMs tend to rate the same texts within each CEFR level higher and lower|
|Step 5 - finding non-collinear-variables.ipynb| (1) Investigating whether any pair of predictors in any of the models has a pairwise Pearson correlation above 0.7 or (2) A variance inflation factor above 5|
|Step 6 - Ordinal regression|Creating and running the 9 models via 5 fold cross-validation|