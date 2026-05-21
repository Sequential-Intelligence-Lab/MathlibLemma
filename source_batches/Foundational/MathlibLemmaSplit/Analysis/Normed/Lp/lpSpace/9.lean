import Mathlib

lemma Memℓp.of_pointwise_le {α : Type*} {E : α → Type*} {p : ℝ≥0∞}
    [∀ i, NormedAddCommGroup (E i)]
    {f g : ∀ i, E i} (hf : Memℓp f p)
    (hfg : ∀ i, ‖g i‖ ≤ ‖f i‖) :
    Memℓp g p := by
  sorry
