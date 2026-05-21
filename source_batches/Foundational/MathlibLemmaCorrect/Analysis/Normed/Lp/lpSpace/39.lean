import Mathlib

lemma lp.norm_sub_le_of_nonneg {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] [Fact (1 ≤ (p : ℝ≥0∞))]
    {p : ℝ≥0∞} (f g : lp E p) :
    ‖f - g‖ ≤ ‖f‖ + ‖g‖ := by
  sorry
