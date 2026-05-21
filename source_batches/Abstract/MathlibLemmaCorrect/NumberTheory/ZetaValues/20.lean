import Mathlib

lemma fourierCoeff_bernoulli_symm (k : ℕ) (n : ℤ) :
    fourierCoeff ((↑) ∘ periodizedBernoulli k : 𝕌 → ℂ) (-n) =
      (-1 : ℂ)^k * fourierCoeff ((↑) ∘ periodizedBernoulli k) n := by
  sorry
