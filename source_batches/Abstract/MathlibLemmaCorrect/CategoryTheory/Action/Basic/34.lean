import Mathlib

lemma Action.isIso_of_hom_isIso'
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N : Action V G} (f : M ⟶ N) (hf : IsIso f.hom) :
    IsIso f := by
  sorry
