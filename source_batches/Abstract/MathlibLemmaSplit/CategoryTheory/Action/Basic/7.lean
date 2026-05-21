import Mathlib

lemma Action.ρ_eq_iff {V : Type*} [Category V]
    {G : Type*} [Monoid G] {A B : Action V G} (hV : A.V = B.V) :
    A.ρ = B.ρ ↔ A = B := by
  sorry
