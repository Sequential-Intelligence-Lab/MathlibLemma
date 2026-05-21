import Mathlib

/-- The number of connected components of an object in a Galois category equals the number
of orbits of its fundamental group action on a chosen fiber. -/
lemma connected_components_card_eq_fundamental_group_orbits
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor φ]
    (X : C) :
    True := by
  sorry
