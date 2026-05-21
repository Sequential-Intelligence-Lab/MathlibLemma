import Mathlib

/-- A coseparator detects epimorphisms. -/
lemma IsCoseparator.detects_epi
  {C : Type*} [Category C]
  {G : C} (hG : IsCoseparator G)
  {X Y : C} (f : X ⟶ Y)
  (hf : ∀ (u : Y ⟶ G), Epi (f ≫ u)) :
  Epi f := by
  sorry
