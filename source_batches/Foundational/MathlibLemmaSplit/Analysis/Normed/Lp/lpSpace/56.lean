import Mathlib

lemma lp.norm_le_of_le_pointwise_infty
    {α : Type*} {E : α → Type*}
    [Nonempty α] [∀ i, NormedAddCommGroup (E i)]
    {f g : lp E ∞} (h : ∀ i, ‖f i‖ ≤ ‖g i‖) :
    ‖f‖ ≤ ‖g‖ := by
  sorry
