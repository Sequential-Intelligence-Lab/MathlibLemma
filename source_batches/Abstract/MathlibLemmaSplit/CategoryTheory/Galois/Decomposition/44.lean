import Mathlib

/-- In a Galois category, the fiber of a finite product is the product of fibers. -/
lemma fiberFunctor_product_fiber
    {C : Type u} [Category C] [HasFiniteProducts C]
    [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {ι : Type v} [Fintype ι] (X : ι → C) :
    Nonempty ((F.obj (∏ X)) ≃ (∀ i, F.obj (X i))) := by
  sorry
