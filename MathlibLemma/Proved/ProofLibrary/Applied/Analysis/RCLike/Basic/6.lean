import Mathlib

lemma RCLike.re_ofReal (K : Type*) [RCLike K] (x : ℝ) :
    RCLike.re (RCLike.ofReal x : K) = x := by
  -- This is exactly the `re_ofReal` field/axiom of the `RCLike` typeclass.
  simpa using (RCLike.re_ofReal (x := x) : RCLike.re (RCLike.ofReal x : K) = x)
