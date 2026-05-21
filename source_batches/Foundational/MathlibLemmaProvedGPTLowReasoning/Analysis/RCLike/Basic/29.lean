import Mathlib

lemma RCLike.normSq_real (x : ℝ) :
    RCLike.normSq (x : ℝ) = x * x := by
  -- Expand the definition of `RCLike.normSq` and simplify using the `RCLike` structure on ℝ
  simpa [RCLike.normSq]