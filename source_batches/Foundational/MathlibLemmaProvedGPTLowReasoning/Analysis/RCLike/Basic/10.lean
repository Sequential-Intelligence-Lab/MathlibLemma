import Mathlib

lemma RCLike.re_sub (K : Type*) [RCLike K] (z w : K) :
    RCLike.re (z - w) = RCLike.re z - RCLike.re w := by
  -- Rewrite subtraction as addition with negation and use additivity of `re`
  simpa [sub_eq_add_neg] using RCLike.re_add z (-w)