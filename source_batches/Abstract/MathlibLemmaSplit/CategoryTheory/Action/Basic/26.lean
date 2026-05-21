import Mathlib

lemma Action.Hom.comp_isIso
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N K : Action V G} (f : M ⟶ N) (g : N ⟶ K)
    [IsIso f] [IsIso g] : IsIso (f ≫ g) := by
  sorry
