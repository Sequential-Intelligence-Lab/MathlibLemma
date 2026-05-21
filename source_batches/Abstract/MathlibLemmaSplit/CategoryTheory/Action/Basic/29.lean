import Mathlib

lemma Action.Hom.comp_eq_id_of_isIso
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N : Action V G} (f : M ⟶ N) [IsIso f] :
    f ≫ inv f = 𝟙 M := by
  sorry
