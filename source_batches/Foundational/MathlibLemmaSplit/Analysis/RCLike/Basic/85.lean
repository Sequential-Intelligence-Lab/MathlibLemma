import Mathlib

lemma RCLike.re_normSq (K : Type*) [RCLike K] (z : K) :
    (RCLike.re (RCLike.normSq z : K)) = RCLike.normSq z := by
  sorry
