import Mathlib

lemma RCLike.isSelfAdjoint_iff_conj_eq (K : Type*) [RCLike K] (z : K) :
    IsSelfAdjoint z ↔ RCLike.conj z = z := by
  sorry
