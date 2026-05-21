import Mathlib

lemma RCLike.re_pow_two (K : Type*) [RCLike K] (z : K) :
    RCLike.re (z ^ 2) =
      RCLike.re z * RCLike.re z - RCLike.im z * RCLike.im z := by
  -- Use the existing formula for the real part of a product and rewrite z^2 as z * z
  simpa [pow_two] using (RCLike.mul_re z z)
