import Mathlib

lemma lp.norm_sub_single_le {α : Type*} {E : α → Type*}
    [DecidableEq α] [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} [Fact (1 ≤ p)]
    (f : lp E p) (i : α) :
    ‖f - lp.single p i (f i)‖ ≤ ‖f‖ := by
  sorry
