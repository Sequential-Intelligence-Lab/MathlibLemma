import Mathlib

lemma RCLike.conj_smul_real (K : Type*) [RCLike K] (x : ℝ) (z : K) :
    RCLike.conj ((x : K) * z) = (x : K) * RCLike.conj z := by
  sorry
