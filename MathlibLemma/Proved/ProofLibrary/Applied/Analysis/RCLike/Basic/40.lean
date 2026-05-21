import Mathlib

lemma RCLike.im_pow_two (K : Type*) [RCLike K] (z : K) :
    RCLike.im (z ^ 2) =
      2 * RCLike.re z * RCLike.im z := by
  -- First prove the statement for z * z, then rewrite z ^ 2 = z * z
  have h' : RCLike.im (z * z) = 2 * RCLike.re z * RCLike.im z := by
    calc
      RCLike.im (z * z)
          = RCLike.re z * RCLike.im z + RCLike.im z * RCLike.re z := by
              simpa using RCLike.im_mul z z
      _ = RCLike.re z * RCLike.im z + RCLike.re z * RCLike.im z := by
              simpa [mul_comm]
      _ = 2 * RCLike.re z * RCLike.im z := by
              ring
  simpa [pow_two] using h'
