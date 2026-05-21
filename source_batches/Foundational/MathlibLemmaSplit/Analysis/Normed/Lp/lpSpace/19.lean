import Mathlib

lemma lp.norm_coeFn_le {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} {f : lp E p} (i : α) :
    ‖f i‖ ≤ ‖f‖ := by
  sorry
