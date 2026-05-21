import Mathlib

/-- The fiber of a finite coproduct in a Galois category is the disjoint union of fibers. -/
lemma fiberFunctor_coproduct_fiber
    {C : Type u} [Category C] [HasFiniteCoproducts C]
    [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {ι : Type v} [Fintype ι] (X : ι → C) :
    Nonempty ((F.obj (∐ X)) ≃ (Σ i, F.obj (X i))) := by
  sorry
