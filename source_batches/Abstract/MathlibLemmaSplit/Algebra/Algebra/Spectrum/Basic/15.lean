import Mathlib

lemma spectrum.subset_real_points_of_isROrC
    {𝕂 A : Type*} [IsROrC 𝕂] [Ring A] [Algebra 𝕂 A]
    (a : A) (h : IsSelfAdjoint a) :
    spectrum 𝕂 a ⊆ {z : 𝕂 | IsROrC.re z = z} := by
  sorry
