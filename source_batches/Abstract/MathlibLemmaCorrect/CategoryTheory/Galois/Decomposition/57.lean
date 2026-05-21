import Mathlib

/-- The Galois group of a Galois category is determined by any chosen Galois object. -/
lemma galois_group_determined_by_object
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor φ]
    (A : C) [IsGalois A] :
    True := by
  sorry
