import Mathlib

lemma lp.norm_le_ciSup_apply {α : Type*} {E : α → Type*}
    [Nonempty α] [∀ i, NormedAddCommGroup (E i)]
    (f : lp E ∞) :
    ‖f‖ ≤ ⨆ i, ‖f i‖ := by
  sorry
