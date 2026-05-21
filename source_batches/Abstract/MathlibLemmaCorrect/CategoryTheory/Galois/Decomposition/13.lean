import Mathlib

/-- A connected component inclusion in a Galois category is extremal mono. -/
lemma connected_component_incl_extremalMono
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (X : C)
    {Y : C} (i : Y ⟶ X) [IsConnected Y] [Mono i] :
    ExtremalMono i := by
  sorry
