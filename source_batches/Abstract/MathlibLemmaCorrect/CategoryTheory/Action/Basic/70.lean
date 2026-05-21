import Mathlib

lemma Action.resEquiv_full
    {V : Type*} [Category V]
    {G H : Type*} [Monoid G] [Monoid H]
    (e : G ≃* H) :
    (Action.resEquiv (V := V) (G := G) (H := H) e).functor.Full := by
  sorry
