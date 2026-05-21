import Mathlib

/-- A finite product of connected objects in a Galois category is connected. -/
lemma connected_of_finite_product
    {C : Type u} [Category C] [HasFiniteProducts C]
    [PreGaloisCategory.GaloisCategory C]
    {ι : Type v} [Fintype ι] (X : ι → C)
    [∀ i, IsConnected (X i)] :
    IsConnected (∏ X) := by
  sorry
