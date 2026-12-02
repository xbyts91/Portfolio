# Rough Path Meets Deep Learning: Neural CDE

Summer 2026 implementation project comparing Neural Controlled Differential Equations (Neural CDEs) with recurrent baselines on irregular time-series data.

## Project Overview

This project covers both the mathematical background of rough paths and the practical implementation of continuous-time sequence models.

### Theory Notebook

[`01_theory.ipynb`](./01_theory.ipynb) introduces:

- Motivations for continuous-time time-series models
- Path signatures and Chen's identity
- Neural ODEs as a continuous limit of recurrent models
- Neural CDE formulation and its dependence on an observed path
- Intuitive and rigorous perspectives

### Experiments Notebook

[`02_experiments.ipynb`](./02_experiments.ipynb) compares:

- A bidirectional LSTM baseline
- A Neural CDE model
- Standard ECG5000 time-series classification
- Accuracy under different levels of missing observations
- Training behavior and robustness results

## Reproduction

Install the required packages, including PyTorch, `torchcde`, `torchdiffeq`, NumPy, pandas, scikit-learn, and Matplotlib. Run `01_theory.ipynb` before `02_experiments.ipynb`.
