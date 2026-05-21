import Mathlib

lemma lp.norm_nonneg {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞} (f : lp E p) :
    0 ≤ ‖f‖ := by
  sorry
