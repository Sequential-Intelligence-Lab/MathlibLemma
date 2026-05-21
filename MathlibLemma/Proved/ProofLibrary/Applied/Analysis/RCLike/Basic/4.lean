import Mathlib

lemma RCLike.re_star (K : Type*) [RCLike K] (z : K) :
    RCLike.re (star z) = RCLike.re z := by
  -- `star z` is definitionally `RCLike.conj z`, and we have
  -- `RCLike.re_conj : RCLike.re (RCLike.conj z) = RCLike.re z`.
  -- `simpa` bridges these.
  simpa using (RCLike.re_conj z)
