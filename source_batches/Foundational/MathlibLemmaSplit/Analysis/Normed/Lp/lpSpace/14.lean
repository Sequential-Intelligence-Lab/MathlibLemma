import Mathlib

lemma Memℓp_infty_of_bddAbove_range_norm {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {f : ∀ i, E i}
    (hf : BddAbove (Set.range fun i => ‖f i‖)) : Memℓp f ∞ := by
  sorry
