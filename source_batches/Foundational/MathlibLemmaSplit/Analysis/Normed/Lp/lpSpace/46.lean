import Mathlib

lemma lp.single_eq_zero_iff {α : Type*} {E : α → Type*}
    [DecidableEq α] [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} {i : α} {x : E i} :
    lp.single p i x = 0 ↔ x = 0 := by
  sorry
