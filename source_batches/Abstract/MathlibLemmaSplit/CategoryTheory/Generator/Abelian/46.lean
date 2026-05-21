import Mathlib

/-- The cokernel of a map between projective objects is projective (in a dual Grothendieck). -/
lemma Projective.cokernel
  {C : Type*} [Category C] [Abelian C]
  [HasColimits C] [AB5op C]
  {X Y : C} [Projective X] [Projective Y] (f : X ⟶ Y) :
  Projective (cokernel f) := by
  sorry
