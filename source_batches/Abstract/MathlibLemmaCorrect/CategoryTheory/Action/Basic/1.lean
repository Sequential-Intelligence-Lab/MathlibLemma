import Mathlib

lemma Action.ext_ρ_fun {V : Type*} [Category V] {G : Type*} [Monoid G]
    {A B : Action V G} (hV : A.V = B.V)
    (hρ : ∀ g, A.ρ g = eqToHom hV ≫ B.ρ g ≫ eqToHom hV.symm) :
    A = B := by
  sorry
