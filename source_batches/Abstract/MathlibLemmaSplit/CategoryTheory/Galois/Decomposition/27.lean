import Mathlib

/-- A finite disjoint union of connected objects in a Galois category is determined uniquely
by its fiber decomposition. -/
lemma obj_eq_of_fiber_decomp
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {X Y : C}
    (hX : ∃ (ι : Type) (f : ι → C) (g : (i : ι) → f i ⟶ X),
      IsColimit (Cofan.mk X g) ∧ ∀ i, IsConnected (f i) ∧ Finite ι)
    (hY : ∃ (ι : Type) (f : ι → C) (g : (i : ι) → f i ⟶ Y),
      IsColimit (Cofan.mk Y g) ∧ ∀ i, IsConnected (f i) ∧ Finite ι)
    (hF : F.obj X ≃ F.obj Y) :
    Nonempty (X ≅ Y) := by
  sorry
