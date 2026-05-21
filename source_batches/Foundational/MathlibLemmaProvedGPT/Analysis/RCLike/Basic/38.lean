import Mathlib

lemma RCLike.im_conj_mul (K : Type*) [RCLike K] (z : K) :
    RCLike.im (star z * z) = 0 := by
  simpa [mul_comm] using (RCLike.im_mul_conj z)