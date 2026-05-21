import Mathlib

lemma RCLike.re_add (K : Type*) [RCLike K] (z w : K) :
    RCLike.re (z + w) = RCLike.re z + RCLike.re w := by
  -- `RCLike.re` is a linear map, so it preserves addition.
  simpa using (LinearMap.map_add RCLike.re z w)
