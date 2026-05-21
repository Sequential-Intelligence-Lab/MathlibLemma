import Mathlib

/-- A separator in a preadditive category is a nondegenerate object
with respect to the canonical bilinear pairing. -/
lemma IsSeparator.nondegenerate_bilinear
  {C : Type*} [Category C] [Preadditive C]
  {G : C} (hG : IsSeparator G) :
  ∀ {X : C} (f : X ⟶ G), (∀ g : G ⟶ X, g ≫ f = 0) → f = 0 := by
  sorry
