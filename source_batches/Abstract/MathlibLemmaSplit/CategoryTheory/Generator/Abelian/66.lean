import Mathlib

/-- In an abelian category, a separator is zero iff all hom-sets `Hom(G, X)` are zero. -/
lemma IsSeparator.eq_zero_iff
  {C : Type*} [Category C] [Abelian C]
  {G : C} (hG : IsSeparator G) :
  (G = 0) ↔ (∀ X : C, (G ⟶ X) = {0}) := by
  sorry
