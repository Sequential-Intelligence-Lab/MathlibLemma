import Mathlib

/-- A separator detects monomorphisms. -/
lemma IsSeparator.detects_mono
  {C : Type*} [Category C]
  {G : C} (hG : IsSeparator G)
  {X Y : C} (f : X ⟶ Y)
  (hf : ∀ (u : G ⟶ X), Mono (u ≫ f)) :
  Mono f := by
  sorry
