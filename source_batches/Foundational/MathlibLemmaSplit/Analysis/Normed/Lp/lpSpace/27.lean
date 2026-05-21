import Mathlib

lemma lp.norm_le_iff {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞}
    (f g : lp E p) :
    ‖f‖ ≤ ‖g‖ ↔ ‖f - g‖ ≤ ‖g‖ := by
  sorry
