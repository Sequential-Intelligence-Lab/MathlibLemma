import Mathlib

lemma lp.norm_sum_le {α : Type*} {E : α → Type*} {ι : Type*}
    [∀ i, NormedAddCommGroup (E i)] [Fintype ι]
    {p : ℝ≥0∞} (f : ι → lp E p) :
    ‖∑ i, f i‖ ≤ ∑ i, ‖f i‖ := by
  sorry
