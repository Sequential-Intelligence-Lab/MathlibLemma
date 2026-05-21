import Mathlib

/-- In an abelian category, a generator detects epimorphisms. -/
lemma IsGenerator.detects_epi
  {C : Type*} [Category C] [Abelian C]
  {G : C} (hG : IsGenerator G)
  {X Y : C} (f : X ⟶ Y)
  (hf : ∀ (u : G ⟶ X), Epi (u ≫ f)) :
  Epi f := by
  sorry
