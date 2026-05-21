import Mathlib

/-- Any two fiber functors from a Galois category to `FintypeCat` are naturally isomorphic. -/
lemma fiberFunctor_unique_up_to_iso
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F G : C ⥤ FintypeCat)
    [PreGaloisCategory.FiberFunctor F]
    [PreGaloisCategory.FiberFunctor G] :
    Nonempty (F ≅ G) := by
  sorry
