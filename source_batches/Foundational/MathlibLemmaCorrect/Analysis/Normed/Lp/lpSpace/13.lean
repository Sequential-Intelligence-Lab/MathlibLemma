import Mathlib

lemma Memℓp_zero_iff_finite_support {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {f : ∀ i, E i} :
    Memℓp f (0 : ℝ≥0∞) ↔ f.support.Finite := by
  sorry
