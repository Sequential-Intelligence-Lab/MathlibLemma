import Mathlib

lemma RCLike.im_of_real_smul (K : Type*) [RCLike K] (x : ℝ) (z : K) :
    RCLike.im ((x : K) * z) = x * RCLike.im z := by
  -- Use the general formula for the imaginary part of a product,
  -- and let `simp` handle `re` and `im` of the real scalar `(x : K)`.
  simpa using RCLike.im_mul (x : K) z