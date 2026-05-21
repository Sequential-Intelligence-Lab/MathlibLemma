import Mathlib

/-- A coseparator in a preadditive category is nondegenerate in the second variable. -/
lemma IsCoseparator.nondegenerate_bilinear
  {C : Type*} [Category C] [Preadditive C]
  {G : C} (hG : IsCoseparator G) :
  ∀ {X : C} (f : G ⟶ X), (∀ g : X ⟶ G, f ≫ g = 0) → f = 0 := by
  sorry
