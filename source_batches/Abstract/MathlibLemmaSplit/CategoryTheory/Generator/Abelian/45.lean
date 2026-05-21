import Mathlib

/-- The kernel of a map between injective objects is injective (in a Grothendieck category). -/
lemma Injective.kernel
  {C : Type*} [Category C] [Abelian C] [Grothendieck C]
  {X Y : C} [Injective X] [Injective Y] (f : X ⟶ Y) :
  Injective (kernel f) := by
  sorry
