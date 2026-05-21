import Mathlib

lemma RCLike.re_mul_I (K : Type*) [RCLike K] (z : K) :
    RCLike.re (z * RCLike.I) = - RCLike.im z := by
  simpa using RCLike.re_mul_I (z := z)
