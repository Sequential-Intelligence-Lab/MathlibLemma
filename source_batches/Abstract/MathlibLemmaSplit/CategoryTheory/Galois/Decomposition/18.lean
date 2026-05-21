import Mathlib

/-- The initial object in a Galois category has empty fiber under a fiber functor. -/
lemma initial_fiber_isEmpty
    {C : Type u} [Category C] [HasInitial C]
    [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F] :
    IsEmpty (F.obj (⊥_ C)) := by
  sorry
