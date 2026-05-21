import Mathlib

/-- If a morphism between connected objects in a Galois category is not an isomorphism,
then its image is a proper connected subobject. -/
lemma connected_nonIso_has_proper_connected_image
    {C : Type u} [Category C] [HasImage C]
    [PreGaloisCategory.GaloisCategory C]
    {X Y : C} [IsConnected X] [IsConnected Y]
    (f : X ⟶ Y) (hni : ¬ IsIso f) :
    ∃ (Z : C) (i : Z ⟶ Y), Mono i ∧ IsConnected Z ∧
      ∃ (m : X ⟶ Z), m ≫ i = f ∧ (¬ IsIso i) := by
  sorry
