import Mathlib

lemma Action.resEquiv_faithful
    {V : Type*} [Category V]
    {G H : Type*} [Monoid G] [Monoid H]
    (e : G ≃* H) :
    (Action.resEquiv (V := V) (G := G) (H := H) e).functor.Faithful := by
  sorry
