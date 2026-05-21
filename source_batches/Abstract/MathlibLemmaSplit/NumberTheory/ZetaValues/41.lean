import Mathlib

lemma fourierCoeff_bernoulli_nonzero (k : ℕ) (hk : k ≠ 0) (n : ℤ) (hn : n ≠ 0) :
    fourierCoeff ((↑) ∘ periodizedBernoulli k : 𝕌 → ℂ) n ≠ 0 := by
  sorry
