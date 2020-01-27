# Introduction
Quality estimation for machine translation models is important task in the practical scenarios. Such scenarios assumes that machine translation is used as optimization method to reduce time and cost of human translations. However, state-of-the-art models are not capable of producing perfect translations and therefore we need verify and fix its output by human translators. To help human evaluators find and fix errors typicaly Quality Estimation model is used. Such model is able to predict whether given pair source-target is correct or not. In this report we present system for Quality Estimation model generation and their results.

## Sentence-level Baseline Features
Following features are used in WMT12-17 quality estimation shared task and are considered as baseline features:

1. (f1001) number of tokens in the source sentence
2. (f1002) number of tokens in the target sentence
3. (f1006) average source token length
4. (f1009) LM probability of source sentence
5. (f1012) LM probability of target sentence
6. (f1015) number of occurrences of the target word within the target hypothesis (averaged for all words in the hypothesis - type/token ratio)
7. (f1022) average number of translations per source word in the sentence (as given by IBM 1 table thresholded such that prob(t|s) > 0.2)
8. (f1036) average number of translations per source word in the sentence (as given by IBM 1 table thresholded such that prob(t|s) > 0.01) weighted by the inverse frequency of each word in the source corpus
9. (f1046) percentage of unigrams in quartile 1 of frequency (lower frequency words) in a corpus of the source language (SMT training corpus)
10. (f1049) percentage of unigrams in quartile 4 of frequency (higher frequency words) in a corpus of the source language
11. (f1050) percentage of bigrams in quartile 1 of frequency of source words in a corpus of the source language
12. (f1053) percentage of bigrams in quartile 4 of frequency of source words in a corpus of the source language
13. (f1054) percentage of trigrams in quartile 1 of frequency of source words in a corpus of the source language
14. (f1057) percentage of trigrams in quartile 4 of frequency of source words in a corpus of the source language
15. (f1058) percentage of unigrams in the source sentence seen in a corpus (SMT training corpus)
16. (f1074) number of punctuation marks in the source sentence
17. (f1075) number of punctuation marks in the target sentence

During feature selection (using LinearSVC) following features has been selected as most important ones to the learning: 6, 9, 10, 13, 14

It is worth mentioning that when selected features are `1, 2, 3, 16, 17` all 3 models perform at the same level as when feature selection method is applied on all available feature set or if model is trained with all features. This, in my opinion, suggest that there might be some bias in the dataset. When we investigate what are those selected features we can see that alhtough they might be good indicators that sentence has been wrongly translated, but those features will fail to generalize on different models.

# Method
## Dataset
All data are downloaded from WMT18 Shared Task: Quality Estimation [page](http://www.statmt.org/wmt18/quality-estimation-task.html).

Data statistics:

| Split | Size (sentences) |
|-------|------------------|
| Train | 13442            |
| Dev   | 1000             |
| Test  | 1023             |

To download dataset run `./on-quality-estimation/scripts/download-data.sh`

## Support-Vector Machines (SVM)
Model configuration: `on-quality-estimation/config/svc.cfg`
Model parameters:
```
C=1.0,
break_ties=False,
coef0=0.0,
decision_function_shape='ovr',
degree=3,
gamma='scale',
kernel='rbf',
max_iter=-1,
shrinking=True,
```

## Decision Trees (DT)
Model configuration: `on-quality-estimation/config/dt.cfg`
Model parameters:
```
ccp_alpha=0.0
criterion='gini',
```

## Multilayer Perceptron (MLP)
Model configuration: `on-quality-estimation/config/mlp.cfg`
Model parameters:
```
activation='relu',
alpha=0.0001,
beta_1=0.9,
beta_2=0.999,
early_stopping=False,
epsilon=1e-08,
hidden_layer_sizes=(100,),
learning_rate='constant',
learning_rate_init=0.001,
max_fun=15000,
max_iter=200,
momentum=0.9,
n_iter_no_change=10,
nesterovs_momentum=True,
power_t=0.5,
shuffle=True,
solver='adam',
validation_fraction=0.1
)
```
This learning method will generate different results each time it is run,
even when `random_seed` parameters is same. Below table present differences
in results across 10 different runs of MLP learning. All rounds have exacly
same parameters.

| run no. | F1 score  | Accuracy |
|---------|-----------|----------|
| 1       | 83,5411%  | 73,60%   |
| 2       | 83,0750%  | 72,70%   |
| 3       | 83,6363%  | 73,90%   |
| 4       | 83,4170%  | 73,60%   |
| 5       | 83,4271%  | 73,50%   |
| 6       | 83,1055%  | 72,80%   |
| 7       | 83,4771%  | 73,20%   |
| 8       | 83,2920%  | 73,00%   |
| 9       | 83,3962%  | 73,60%   |
| 10      | 83,3436%  | 73,10%   |
| std     | 0.16780   | 0.37682  |


# Results
Below we present results of best models trained in our experiments and stored in the `models/` path.

| Method           | F1 score  | Accuracy |
|------------------|-----------|----------|
| MLP              | 83,56%    | 74,00%   |
| SVM              | 83,05%    | 71,40%   |
| Decision Trees   | 76,90%    | 66,90%   |

## Examples

| src                      | trg                            | pred | gt |
|--------------------------|--------------------------------|------|----|
| list item element      . | Listeneintrag .                | 0    | 1  |
| connecting text frames . | verbinden von Textrahmen .     | 0    | 1  |
| see Mask Smart Filters . | siehe Smartfilter maskieren .  | 1    | 1  |
| advances a page .        | - fügt eine Seite an .         | 1    | 0  |