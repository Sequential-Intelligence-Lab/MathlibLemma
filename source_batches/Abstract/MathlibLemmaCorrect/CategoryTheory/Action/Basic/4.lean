import Mathlib

lemma Action.trivial_unique {V : Type*} [Category V]
    {G : Type*} [Monoid G] (X : V) (A : Action V G) (hV : A.V = X)
    (hρ : ∀ g, A.ρ g = 𝟙 X) :
    A = Action.trivial (V := V) G X := by
  sorry
