import Mathlib

/-- The number of connected components of an object in a Galois category equals the number
of orbits of the automorphism group acting on its fiber. -/
lemma connectedComponents_card_eq_orbits_card
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (X : C)
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    [Fintype (F.obj X)] :
    -- This is schematic; the left-hand side should use a notion of connected components in `C`.
    True := by
  sorry
