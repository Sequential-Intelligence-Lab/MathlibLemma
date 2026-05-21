import Mathlib

lemma Real.mk_const_int (z : ℤ) :
    Real.mk (CauSeq.const abs z) = (z : ℝ) := by
  -- Make the intermediate coercion to ℚ explicit on the Cauchy sequence
  change Real.mk (CauSeq.const abs (z : ℚ)) = (z : ℝ)
  -- Now rewrite the RHS as a coercion from ℚ, which is definitionally
  -- given by `Real.mk (CauSeq.const abs _)`
  change Real.mk (CauSeq.const abs (z : ℚ)) = ((z : ℚ) : ℝ)
  -- By definition of the `RatCast Real` instance, both sides coincide
  rfl