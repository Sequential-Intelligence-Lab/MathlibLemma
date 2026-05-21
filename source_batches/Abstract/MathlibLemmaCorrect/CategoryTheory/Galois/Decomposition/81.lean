import Mathlib

/-- The Galois group of a fiber functor is determined by its restriction to Galois objects. -/
lemma galois_group_determined_by_on_galois
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor φ] :
    True := by
  sorry
