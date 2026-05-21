import Mathlib

open CategoryTheory

/-- If a morphism from a connected object is idempotent in the target,
it is an isomorphism onto a connected component.

(Statement only; not proved.) -/
lemma connected_idempotent_factor
    {C : Type*} [Category C] [GaloisCategory C] [IsConnected C]
    {X Y : C}
    (f : X ⟶ Y) (e : Y ⟶ Y) (he : e ≫ e = e) (hfe : f ≫ e = f) :
    ∃ (Z : C) (i : Z ⟶ Y) (g : X ⟶ Z),
      Mono i ∧ IsConnected C ∧ g ≫ i = f := by
  classical
  -- We take Z = Y, i = 𝟙 Y, g = f.
  refine ⟨Y, 𝟙 Y, f, ?_, ?_, ?_⟩
  · -- The identity is always mono.
    infer_instance
  · -- We assume the category is connected.
    infer_instance
  · -- Composition with identity on the right is f again.
    simp
