import Mathlib

lemma RCLike.im_neg (K : Type*) [RCLike K] (z : K) :
    RCLike.im (-z) = - RCLike.im z := by
  -- `RCLike.imLm` is the ℝ-linear map giving the imaginary part.
  -- Using its linearity, we have `map_neg` for free.
  simpa using (RCLike.imLm (K := K)).map_neg z