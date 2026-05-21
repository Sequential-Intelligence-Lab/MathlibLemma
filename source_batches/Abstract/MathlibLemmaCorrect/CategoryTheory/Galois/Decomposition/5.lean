import Mathlib

/-- A connected object in a Galois category has non-empty fiber under a fiber functor. -/
lemma FiberFunctor.obj_connected_nonempty
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    (X : C) [IsConnected X] :
    Nonempty (F.obj X) := by
  sorry
