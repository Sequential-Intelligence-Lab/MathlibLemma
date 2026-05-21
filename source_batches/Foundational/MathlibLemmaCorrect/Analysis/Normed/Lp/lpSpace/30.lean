import Mathlib

lemma lp.norm_infty_le_iff {α : Type*} {E : α → Type*}
    [Nonempty α] [∀ i, NormedAddCommGroup (E i)]
    {f : lp E ∞} {C : ℝ} :
    ‖f‖ ≤ C ↔ ∀ i, ‖f i‖ ≤ C := by
  sorry
