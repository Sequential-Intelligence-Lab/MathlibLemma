import Mathlib

lemma lp.single_support_subset {α : Type*} {E : α → Type*}
    [DecidableEq α] [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} (i : α) (x : E i) :
    (lp.single p i x).support ⊆ {i} := by
  sorry
