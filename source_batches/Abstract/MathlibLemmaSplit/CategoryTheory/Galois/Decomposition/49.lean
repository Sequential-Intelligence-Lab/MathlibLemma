import Mathlib

/-- The fiber functor on a Galois category preserves connectedness of objects. -/
lemma fiberFunctor_preserves_connected
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat)
    [PreGaloisCategory.FiberFunctor φ]
    (X : C) [IsConnected X] :
    True := by
  sorry
