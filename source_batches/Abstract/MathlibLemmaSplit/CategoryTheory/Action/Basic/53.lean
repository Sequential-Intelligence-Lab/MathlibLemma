import Mathlib

lemma Action.forget_epi_iff
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N : Action V G} (f : M ⟶ N) :
    Epi f ↔ Epi f.hom := by
  sorry
