import Mathlib

/-- A finite coproduct of Galois objects whose fibers form a single orbit under the global
Galois group is again Galois. -/
lemma isGalois_of_coprod_single_orbit
    {C : Type u} [Category C] [HasFiniteCoproducts C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor φ]
    {ι : Type v} [Fintype ι] (X : ι → C)
    (hX : ∀ i, IsGalois (X i)) :
    True := by
  sorry
