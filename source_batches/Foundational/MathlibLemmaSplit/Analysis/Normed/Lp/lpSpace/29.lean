import Mathlib

lemma lp.norm_finset_sum_le {α : Type*} {E : α → Type*} {ι : Type*}
    [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} (s : Finset ι) (f : ι → lp E p) :
    ‖∑ i ∈ s, f i‖ ≤ ∑ i ∈ s, ‖f i‖ := by
  sorry
