import Mathlib

lemma RCLike.im_neg (K : Type*) [RCLike K] (z : K) :
    RCLike.im (-z) = - RCLike.im z := by
  -- `RCLike.im` is an ℝ-linear map, so it preserves negation.
  simpa using (RCLike.im.map_neg z)
