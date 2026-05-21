import Mathlib

lemma spectrum.eq_union_pos_neg_of_selfAdjoint
    {𝕂 A : Type*} [IsROrC 𝕂] [StarRing A] [Ring A] [Algebra 𝕂 A]
    (a : A) (h : IsSelfAdjoint a) :
    spectrum 𝕂 a =
      {z : 𝕂 | IsROrC.re z ≥ 0 ∧ z ∈ spectrum 𝕂 a} ∪
      {z : 𝕂 | IsROrC.re z ≤ 0 ∧ z ∈ spectrum 𝕂 a} := by
  sorry
