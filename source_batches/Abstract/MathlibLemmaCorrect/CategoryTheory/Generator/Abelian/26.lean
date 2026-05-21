import Mathlib

/-- In an abelian category, a cogenerator detects monomorphisms. -/
lemma IsCogenerator.detects_mono
  {C : Type*} [Category C] [Abelian C]
  {G : C} (hG : IsCogenerator G)
  {X Y : C} (f : X ⟶ Y)
  (hf : ∀ (u : Y ⟶ G), Mono (f ≫ u)) :
  Mono f := by
  sorry
