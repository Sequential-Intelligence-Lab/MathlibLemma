import Mathlib

lemma lp.single_support_eq {α : Type*} {E : α → Type*}
    [DecidableEq α] [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} {i : α} {x : E i} (hx : x ≠ 0) :
    (lp.single p i x).support = {i} := by
  sorry
