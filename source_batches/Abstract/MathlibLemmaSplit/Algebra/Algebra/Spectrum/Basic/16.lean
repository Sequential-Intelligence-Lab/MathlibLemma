import Mathlib

lemma spectrum.subset_closedBall_norm
    {𝕂 A : Type*} [IsROrC 𝕂] [NormedRing A] [NormedAlgebra 𝕂 A]
    (a : A) :
    spectrum 𝕂 a ⊆ {z : 𝕂 | ‖z‖ ≤ ‖a‖} := by
  sorry
