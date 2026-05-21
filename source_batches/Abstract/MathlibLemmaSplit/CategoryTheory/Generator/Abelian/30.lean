import Mathlib

/-- A coseparator detects isomorphisms. -/
lemma IsCoseparator.detects_isIso
  {C : Type*} [Category C]
  {G : C} (hG : IsCoseparator G)
  {X Y : C} (f : X ⟶ Y)
  (hf : ∀ (u : Y ⟶ G), IsIso (f ≫ u)) :
  IsIso f := by
  sorry
