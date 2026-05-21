import Mathlib

lemma RCLike.normSq_ofReal (K : Type*) [RCLike K] (x : ℝ) :
    RCLike.normSq (RCLike.ofReal x : K) = x * x := by
  -- `normSq` is defined via real and imaginary parts; for `ofReal x`,
  -- the imaginary part is zero and the real part is `x`.
  -- Let `simp` unfold `normSq` and simplify the arithmetic.
  simpa [RCLike.normSq, pow_two, mul_comm]
