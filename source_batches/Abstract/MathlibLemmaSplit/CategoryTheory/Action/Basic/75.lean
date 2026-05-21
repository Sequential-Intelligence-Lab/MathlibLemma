import Mathlib

lemma Functor.mapAction_full_iff
    {V W : Type*} [Category V] [Category W]
    (F : V ⥤ W) (G : Type*) [Monoid G]
    [F.Full] :
    (F.mapAction G).Full := by
  sorry
