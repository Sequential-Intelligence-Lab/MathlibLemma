import Mathlib

lemma fourier_series_bernoulli_uniform_convergent (k : ℕ) (hk : k ≠ 1) :
    UniformConvergence (fun N : ℕ => fun x : 𝕌 =>
      ∑ n in Finset.Icc (- (N : ℤ)) N,
        fourierCoeff ((↑) ∘ periodizedBernoulli k) n * fourier n x)
      (fun x => (↑) (periodizedBernoulli k x)) := by
  sorry
