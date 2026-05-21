import Mathlib

lemma hasSum_fourier_series_bernoulli_pointwise (k : ℕ) (hk : k ≠ 1) (x : ℝ)
    (hx : x ∈ Set.Ioc (0 : ℝ) 1) :
    HasSum (fun n : ℤ =>
      fourierCoeff ((↑) ∘ periodizedBernoulli k : 𝕌 → ℂ) n * fourier n (x : 𝕌))
      (bernoulliFun k x) := by
  sorry
