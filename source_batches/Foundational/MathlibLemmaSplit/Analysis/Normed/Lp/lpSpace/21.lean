import Mathlib

lemma lp.norm_eq_ciSup' {α : Type*} {E : α → Type*}
    [Nonempty α] [∀ i, NormedAddCommGroup (E i)]
    (f : lp E ∞) :
    ‖f‖ = sSup (Set.range fun i => ‖f i‖) := by
  sorry
