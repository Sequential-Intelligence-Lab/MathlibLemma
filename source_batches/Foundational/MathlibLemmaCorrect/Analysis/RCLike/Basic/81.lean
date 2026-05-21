import Mathlib

lemma RCLike.im_tsum {K : Type*} [RCLike K]
    {α : Type*} {f : α → K} (hf : Summable f) :
    RCLike.im (∑' a, f a) = ∑' a, RCLike.im (f a) := by
  sorry
