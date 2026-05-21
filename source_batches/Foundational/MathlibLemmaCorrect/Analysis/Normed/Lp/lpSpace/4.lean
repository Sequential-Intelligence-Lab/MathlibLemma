import Mathlib

lemma Memℓp.sub_iff {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞}
    {f g : ∀ i, E i} :
    Memℓp (f - g) p ↔ Memℓp (g - f) p := by
  sorry
