import Mathlib

/-- The group of automorphisms of a fiber functor on a Galois category acts faithfully on
every fiber. -/
lemma auto_fiberFunctor_acts_faithfully_on_all_fibers
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor φ] :
    True := by
  sorry
