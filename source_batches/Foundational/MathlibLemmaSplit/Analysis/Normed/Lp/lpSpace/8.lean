import Mathlib

lemma Memℓp_of_le {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞}
    {f g : ∀ i, E i} (hf : Memℓp f p)
    (hfg : ∀ i, ‖g i‖ ≤ ‖f i‖) : Memℓp g p := by
  sorry
