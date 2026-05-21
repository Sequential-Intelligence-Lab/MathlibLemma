import Mathlib

/-- Fiber functors on a Galois category reflect connectedness. -/
lemma fiberFunctor_reflects_connected
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {X : C}
    (h : ∀ (Y Z : C) (f g : Y ⟶ X) (hf : F.map f = F.map g), f = g) :
    IsConnected X := by
  sorry
