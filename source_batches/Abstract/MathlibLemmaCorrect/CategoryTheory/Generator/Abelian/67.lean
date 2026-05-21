import Mathlib

/-- In an abelian category, a coseparator is zero iff all hom-sets `Hom(X, G)` are zero. -/
lemma IsCoseparator.eq_zero_iff
  {C : Type*} [Category C] [Abelian C]
  {G : C} (hG : IsCoseparator G) :
  (G = 0) ↔ (∀ X : C, (X ⟶ G) = {0}) := by
  sorry
