import Mathlib

lemma Memℓp_infty_sup_norm {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {f : ∀ i, E i} :
    Memℓp f ∞ ↔ ∃ C, 0 ≤ C ∧ ∀ i, ‖f i‖ ≤ C := by
  sorry
