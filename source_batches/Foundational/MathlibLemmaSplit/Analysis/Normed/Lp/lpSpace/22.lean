import Mathlib

lemma lp.norm_eq_zero_iff' {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞} (f : lp E p) :
    ‖f‖ = 0 ↔ (∀ i, f i = 0) := by
  sorry
