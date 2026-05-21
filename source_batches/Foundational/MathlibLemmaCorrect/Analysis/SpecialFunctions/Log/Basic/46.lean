import Mathlib

lemma Real.log_prod_abs {α : Type*} (s : Finset α) (f : α → ℝ)
    (hf : ∀ a ∈ s, f a ≠ 0) :
    Real.log |∏ a in s, f a| = ∑ a in s, Real.log |f a| := by
  sorry
