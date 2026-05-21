import Mathlib

/-- In an abelian category, subobjects of an injective object are injective if they split. -/
lemma Injective_of_split_mono
  {C : Type*} [Category C] [Abelian C]
  {X Y : C} [Injective Y] (f : X ⟶ Y) [Mono f]
  (s : Y ⟶ X) (hs : f ≫ s = 𝟙 X) :
  Injective X := by
  sorry
