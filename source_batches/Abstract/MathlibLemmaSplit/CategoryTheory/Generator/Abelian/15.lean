import Mathlib

/-- In an abelian category, the zero object injective and projective implies
every epimorphism splits (one direction of semisimplicity). -/
lemma epi_splits_of_zero_injective_projective
  {C : Type*} [Category C] [Abelian C]
  [Injective (0 : C)] [Projective (0 : C)] :
  ∀ {X Y : C} (f : X ⟶ Y), Epi f → ∃ s, f ≫ s = 𝟙 Y := by
  sorry
