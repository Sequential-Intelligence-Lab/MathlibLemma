import Mathlib

/-- A connected object in a Galois category is indecomposable with respect to finite coproducts. -/
lemma connected_indecomposable_coprod
    {C : Type u} [Category C] [HasCoproducts C]
    [PreGaloisCategory.GaloisCategory C]
    (X : C) [IsConnected X]
    {Y Z : C} (f : X ≅ Y ⨿ Z) :
    (∃ g : X ⟶ Y, IsIso g) ∨ (∃ h : X ⟶ Z, IsIso h) := by
  sorry
