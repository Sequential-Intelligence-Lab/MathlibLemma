import Mathlib

lemma RCLike.re_inv (K : Type*) [RCLike K] (z : K) :
    RCLike.re z⁻¹ = RCLike.re z / RCLike.normSq z := by
  sorry
