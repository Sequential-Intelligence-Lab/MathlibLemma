import Mathlib

lemma fourierCoeff_bernoulli_zero (k : ℕ) :
    fourierCoeff ((↑) ∘ periodizedBernoulli k : 𝕌 → ℂ) 0 =
      Complex.ofReal (∫ x in (0:ℝ)..1, bernoulliFun k x) := by
  sorry
