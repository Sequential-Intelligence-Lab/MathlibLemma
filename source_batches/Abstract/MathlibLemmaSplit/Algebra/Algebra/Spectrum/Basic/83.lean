import Mathlib

lemma spectrum.bound_of_polynomialGrowth
    {𝕂 A : Type*} [IsROrC 𝕂] [NormedRing A] [NormedAlgebra 𝕂 A]
    (a : A) (C : ℝ) (hC : 0 < C)
    (h : ∀ z : 𝕂, ‖spectrum.resolvent a z‖ ≤ C / (1 + ‖z‖)) :
    spectrum 𝕂 a ⊆ {z : 𝕂 | ‖z‖ ≤ C} := by
  sorry
