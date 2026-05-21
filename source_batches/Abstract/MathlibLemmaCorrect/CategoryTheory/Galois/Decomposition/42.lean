import Mathlib

/-- The functor from a Galois category to finite sets given by a fiber functor is conservative. -/
lemma fiberFunctor_conservative
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat)
    [PreGaloisCategory.FiberFunctor F] :
    CategoryTheory.Functor.Conservative F := by
  sorry
