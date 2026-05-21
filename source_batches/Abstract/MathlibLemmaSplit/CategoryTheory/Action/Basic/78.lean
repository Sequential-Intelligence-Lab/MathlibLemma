import Mathlib

lemma Functor.mapAction_preservesIsIso
    {V W : Type*} [Category V] [Category W]
    (F : V ⥤ W) (G : Type*) [Monoid G]
    {M N : Action V G} (f : M ⟶ N) [IsIso f] :
    IsIso ((F.mapAction G).map f) := by
  sorry
