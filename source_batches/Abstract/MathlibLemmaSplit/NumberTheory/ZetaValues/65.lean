import Mathlib

lemma fourierCoeff_bernoulli_real (k : ℕ) (n : ℤ) :
    fourierCoeff ((↑) ∘ periodizedBernoulli k : 𝕌 → ℂ) n =
      Complex.ofReal (∫ x in 0..1, bernoulliFun k x *
        Real.cos (2*Real.pi*(n:ℝ)*x)) +
      Complex.I * Complex.ofReal (∫ x in 0..1, bernoulliFun k x *
        Real.sin (2*Real.pi*(n:ℝ)*x)) := by
  sorry
