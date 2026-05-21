import Mathlib

/-- In an abelian category, quotient objects of a projective object are projective if they split. -/
lemma Projective_of_split_epi
  {C : Type*} [Category C] [Abelian C]
  {X Y : C} [Projective X] (f : X ⟶ Y) [Epi f]
  (s : Y ⟶ X) (hs : s ≫ f = 𝟙 Y) :
  Projective Y := by
  sorry
