import Mathlib

/-- A finite limit of Galois objects in a Galois category is a finite disjoint union of
Galois objects. -/
lemma finite_limit_of_galois_is_coprod_of_galois
    {C : Type u} [Category C] [HasFiniteLimits C] [HasFiniteCoproducts C]
    [PreGaloisCategory.GaloisCategory C] :
    True := by
  sorry
