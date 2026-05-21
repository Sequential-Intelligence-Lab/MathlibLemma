import Mathlib

lemma lp.norm_pos_iff {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞} {f : lp E p} :
    0 < ‖f‖ ↔ f ≠ 0 := by
  sorry
