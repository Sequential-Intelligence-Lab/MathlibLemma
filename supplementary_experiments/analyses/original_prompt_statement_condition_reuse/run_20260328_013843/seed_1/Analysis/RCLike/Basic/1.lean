import Mathlib

lemma RCLike.im_mul_I (K : Type*) [RCLike K] (z : K) :
    RCLike.im (z * (RCLike.I : K)) = RCLike.re z := by
  sorry