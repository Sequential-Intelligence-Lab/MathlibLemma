import Mathlib

/-- Any automorphism of a fiber functor on a Galois category is determined by its value
on a single Galois object. -/
lemma auto_fiberFunctor_determined_by_galois
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor φ]
    (A : C) [IsGalois A] :
    ∀ (α β : φ ≅ φ), (α.app A = β.app A) → α = β := by
  sorry
