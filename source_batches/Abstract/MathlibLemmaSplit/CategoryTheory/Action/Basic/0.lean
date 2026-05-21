import Mathlib

-- Actions: basic structure-level lemmas

lemma Action.ext_ρ {V : Type*} [Category V] {G : Type*} [Monoid G]
    {A B : Action V G} (hV : A.V = B.V)
    (hρ : A.ρ = B.ρ) : A = B := by
  sorry
