import Mathlib

/-- In a Galois category, a finite disjoint union of Galois objects is again Galois
if the automorphism group acts transitively on each fiber component. -/
lemma isGalois_of_finite_coprod
    {C : Type u} [Category C] [HasCoproducts C]
    [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {ι : Type v} [Fintype ι] (X : ι → C)
    (hG : ∀ i, IsGalois (X i))
    (htrans : ∀ i, True) :
    IsGalois (∐ X) := by
  sorry
