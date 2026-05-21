import Mathlib

/-- A connected component in a Galois category corresponds to a connected component of the
fiber under the fiber functor. -/
lemma connected_component_fiber_correspondence
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat)
    [PreGaloisCategory.FiberFunctor F]
    (X : C) :
    True := by
  sorry
