import Mathlib

lemma lp.eq_iff {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞}
    (f g : lp E p) :
    f = g ↔ (∀ i, f i = g i) := by
  sorry
