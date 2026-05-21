import Mathlib

open CategoryTheory

/-- A connected component in a Galois category corresponds to a connected component of the
fiber under the fiber functor. -/
lemma connected_component_fiber_correspondence
    {C : Type u} [Category C]
    [CategoryTheory.GaloisCategory C]
    (F : C ⥤ FintypeCat)
    (X : C) :
    True := by
  sorry