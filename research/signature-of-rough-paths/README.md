# Signature of Rough Paths

Undergraduate research project in progress.

## Research Topic

This work studies model-free bounds for Asian options using rough-path signatures and semidefinite programming. The notebook is an active research implementation and should be read as work in progress.

## Current Work

- [`asian_signature_sdp_single_maturity.ipynb`](./asian_signature_sdp_single_maturity.ipynb)
  - Defines the relevant word and shuffle algebras
  - Constructs signature-moment constraints
  - Validates derived constraints against Brownian-motion moment identities
  - Uses Carr-Madan relations to convert vanilla prices into moment information
  - Formulates semidefinite programs for lower and upper Asian-option bounds
  - Compares SDP bounds with trivial bounds and Monte Carlo estimates
  - Studies finite-truncation behavior at $N=2,4,6$ and discusses the $N\to\infty$ limit
- [`asian_martingale_transport_multiple_maturities.ipynb`](./asian_martingale_transport_multiple_maturities.ipynb)
  - Builds a shared joint martingale law for Asian options at two maturities
  - Computes finite-state model-free price ranges with a linear program
  - Uses the discrete-time result as a benchmark for a future multi-maturity signature hierarchy

The multiple-maturity notebook is a discrete finite-state martingale-transport prototype, not an extension of the signature SDP. Its quantile marginals and trapezoidal path averages are numerical approximations.

## Status

The repository contains preliminary validation and numerical experiments. Martingale conditions, localizing matrices, implementation choices, and result interpretations remain under active review.
