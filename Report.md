# Introduction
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

## Decision Trees (DT)
Model configuration: `on-quality-estimation/config/dt.cfg`

## Multilayer Perceptron (MLP)
Model configuration: `on-quality-estimation/config/mlp.cfg`

# Results
| Method           | F1 score  | Accuracy |
|------------------|-----------|----------|
| SVM              | 0,00%     | 0,00%    |
| Decision Trees   | 0,00%     | 0,00%    |
| MLP              | 0,00%     | 0,00%    |