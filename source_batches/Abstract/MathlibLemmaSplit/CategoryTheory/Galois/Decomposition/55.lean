import Mathlib

/-- If a functor from a Galois category to `FintypeCat` sends Galois objects to free transitive
actions of a group, then it is a fiber functor. -/
lemma isFiberFunctor_of_sends_galois_to_free_transitive
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat)
    (G : Type v) [Group G]
    (hφ : ∀ (A : C) [IsGalois A],
      True) :
    PreGaloisCategory.FiberFunctor φ := by
  sorry
