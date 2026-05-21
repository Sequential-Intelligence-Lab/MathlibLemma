import Mathlib

/-- Injective objects form a replete subcategory. -/
lemma Injective.replete
  {C : Type*} [Category C] [Abelian C]
  (X : C) (Y : C) (e : X ≅ Y) [Injective X] :
  Injective Y := by
  sorry
