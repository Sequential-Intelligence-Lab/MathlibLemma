import Mathlib

/-- If a morphism is an isomorphism when restricted to each connected component, then it is
an isomorphism. -/
lemma isIso_of_isIso_on_each_connected_component
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    {X Y : C} (f : X ⟶ Y) :
    True := by
  sorry
