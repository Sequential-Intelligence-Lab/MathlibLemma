import Mathlib

/-- If a morphism from a connected object is idempotent in the target, it is an isomorphism
onto a connected component. -/
lemma connected_idempotent_factor
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    {X Y : C} [IsConnected X]
    (f : X ⟶ Y) (e : Y ⟶ Y) (he : e ≫ e = e) (hfe : f ≫ e = f) :
    ∃ (Z : C) (i : Z ⟶ Y) (g : X ⟶ Z),
      Mono i ∧ IsConnected Z ∧ g ≫ i = f := by
  sorry
