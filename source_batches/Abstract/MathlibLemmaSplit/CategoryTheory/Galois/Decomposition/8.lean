import Mathlib

/-- A morphism from a connected object to a finite coproduct factors through some summand. -/
lemma factor_through_coprod_of_connected
    {C : Type u} [Category C] [HasCoproducts C]
    {X : C} [IsConnected X] {ι : Type v} (Y : ι → C)
    (f : X ⟶ ∐ Y) :
    ∃ i : ι, ∃ g : X ⟶ Y i, g ≫ Sigma.ι Y i = f := by
  sorry
