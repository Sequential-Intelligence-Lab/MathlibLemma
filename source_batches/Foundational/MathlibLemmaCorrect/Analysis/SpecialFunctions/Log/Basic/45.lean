import Mathlib

lemma Real.log_prod_ge_sum_log {α : Type*} (s : Finset α) (f : α → ℝ)
    (hf : ∀ a ∈ s, 0 < f a) :
    Real.log (∏ a in s, f a) = ∑ a in s, Real.log (f a) := by
  sorry
