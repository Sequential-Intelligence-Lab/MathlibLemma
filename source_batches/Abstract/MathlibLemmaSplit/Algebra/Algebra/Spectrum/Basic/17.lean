import Mathlib

lemma spectrum.bound_of_norm_le
    {𝕂 A : Type*} [IsROrC 𝕂] [NormedRing A] [NormedAlgebra 𝕂 A]
    (a : A) :
    ∀ z ∈ spectrum 𝕂 a, ‖z‖ ≤ ‖a‖ := by
  sorry
