import Mathlib

/-- The image of a monomorphism between injective objects is injective. -/
lemma Injective.image_of_mono
  {C : Type*} [Category C] [Abelian C]
  {X Y : C} [Injective X] [Injective Y]
  (f : X ⟶ Y) [Mono f] :
  Injective (image f) := by
  sorry
