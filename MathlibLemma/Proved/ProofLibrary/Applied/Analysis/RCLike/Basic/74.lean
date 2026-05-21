import Mathlib

lemma RCLike.isSelfAdjoint_re (K : Type*) [RCLike K] (z : K) :
    IsSelfAdjoint (RCLike.re z : K) := by
  -- Expand the definition of self-adjointness
  unfold IsSelfAdjoint
  -- Make the ℝ → K coercion explicit
  change star ((RCLike.re z : ℝ) : K) = ((RCLike.re z : ℝ) : K)
  -- The star on K fixes real scalars
  simp
