import Mathlib

lemma RCLike.re_series_mul_conj_nonneg {K : Type*} [RCLike K]
    {α : Type*} (f : α → K) (hf : FiniteSupport f) :
    0 ≤ RCLike.re (∑ a, f a * RCLike.conj (f a)) := by
  sorry
