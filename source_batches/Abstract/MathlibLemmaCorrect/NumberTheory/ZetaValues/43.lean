import Mathlib

lemma fourier_series_bernoulli_on_real (k : ℕ) (hk : k ≠ 1) (x : ℝ) (hx : x ∈ Set.Icc 0 1) :
    (↑ (periodizedBernoulli k (x : 𝕌)) : ℂ) =
      ∑' n : ℤ, fourierCoeff ((↑) ∘ periodizedBernoulli k : 𝕌 → ℂ) n *
        fourier n (x : 𝕌) := by
  sorry
