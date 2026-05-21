import Mathlib

/-- The pullback of a connected object along an epimorphism in a Galois category is connected. -/
lemma pullback_connected_of_epi
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    {X Y Z : C} [IsConnected X]
    (f : Y ⟶ Z) [Epi f] (g : X ⟶ Z) :
    IsConnected (pullback g f) := by
  sorry
