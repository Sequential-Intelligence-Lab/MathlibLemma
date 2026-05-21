import Mathlib

lemma RCLike.re_sub (K : Type*) [RCLike K] (z w : K) :
    RCLike.re (z - w) = RCLike.re z - RCLike.re w := by
  -- Rewrite subtraction as addition of the negation and use linearity of `re`.
  simpa [sub_eq_add_neg]
