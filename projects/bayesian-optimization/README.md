# Bayesian Optimization

A seminar resource and reproducible project for Gaussian-process-based Bayesian optimization.

## Project Files

- [`bayesian_optimization_benchmark.ipynb`](./bayesian_optimization_benchmark.ipynb) - project-oriented benchmark and reusable implementation.
- [`bayesian_optimization.ipynb`](./bayesian_optimization.ipynb) - seminar notes covering the algorithm, derivations, and PI/EI implementation.

## Benchmark Project

The benchmark notebook:

- Defines a reusable Bayesian optimizer.
- Uses a Gaussian-process surrogate with a Matérn kernel.
- Compares Probability of Improvement, Expected Improvement, and Upper Confidence Bound.
- Minimizes a reproducible one-dimensional Rastrigin benchmark.
- Reports convergence for a fixed seed and aggregate results across multiple seeds.
- Provides a clear workflow for replacing the synthetic objective with a real expensive experiment.

## Seminar Notebook

The seminar notebook introduces:

- The Bayesian optimization loop.
- Gaussian-process surrogate models.
- Probability of Improvement.
- Expected Improvement.
- Acquisition-function tradeoffs.
- A direct numerical comparison on a one-dimensional objective.

## Setup

Python dependencies include NumPy, SciPy, scikit-learn, Matplotlib, and Jupyter.
