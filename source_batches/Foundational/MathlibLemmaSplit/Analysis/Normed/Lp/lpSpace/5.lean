import Mathlib

lemma Memℓp_add_iff {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞}
    {f g : ∀ i, E i} :
    Memℓp (f + g) p ↔ Memℓp f p ∧ Memℓp g p := by
  sorry
