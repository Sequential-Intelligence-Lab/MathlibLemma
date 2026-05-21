import Mathlib

lemma RCLike.re_tsum {K : Type*} [RCLike K]
    {α : Type*} {f : α → K} (hf : Summable f) :
    RCLike.re (∑' a, f a) = ∑' a, RCLike.re (f a) := by
  sorry
