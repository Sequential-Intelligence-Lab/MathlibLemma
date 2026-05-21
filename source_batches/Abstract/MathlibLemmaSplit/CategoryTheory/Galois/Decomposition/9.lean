import Mathlib

/-- Uniqueness up to isomorphism of factorizations of a morphism from a connected object
through a finite coproduct. -/
lemma factor_through_coprod_of_connected_unique
    {C : Type u} [Category C] [HasCoproducts C]
    {X : C} [IsConnected X] {ι : Type v} [Fintype ι] (Y : ι → C)
    {f : X ⟶ ∐ Y} :
    (∃! (i : ι) (g : X ⟶ Y i), g ≫ Sigma.ι Y i = f) ∨
    (∃ (i j : ι) (g₁ : X ⟶ Y i) (g₂ : X ⟶ Y j),
      i ≠ j ∧ g₁ ≫ Sigma.ι Y i = f ∧ g₂ ≫ Sigma.ι Y j = f) := by
  sorry
