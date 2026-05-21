import Mathlib

/-- A separator detects isomorphisms. -/
lemma IsSeparator.detects_isIso
  {C : Type*} [Category C]
  {G : C} (hG : IsSeparator G)
  {X Y : C} (f : X ⟶ Y)
  (hf : ∀ (u : G ⟶ X), IsIso (u ≫ f)) :
  IsIso f := by
  sorry
