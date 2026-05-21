import Mathlib

lemma RCLike.re_I (K : Type*) [RCLike K] : RCLike.re (RCLike.I : K) = 0 := by
  -- This follows from the existing simp lemmas for `RCLike`.
  simpa using (RCLike.re_I : RCLike.re (RCLike.I : K) = 0)
