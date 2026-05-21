import Mathlib

lemma Action.ρ_eq_iff_pointwise {V : Type*} [Category V]
    {G : Type*} [Monoid G] {A B : Action V G} :
    A.ρ = B.ρ ↔ (∀ g, A.ρ g = B.ρ g) := by
  sorry
