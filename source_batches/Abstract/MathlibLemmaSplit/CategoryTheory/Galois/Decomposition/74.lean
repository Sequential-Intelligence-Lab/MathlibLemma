import Mathlib

/-- A Galois category with a simple Galois group has only two kinds of connected objects:
Galois objects and terminal objects. -/
lemma connected_objects_in_simple_galois_category
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (G : Type v) [Group G] [Group.IsSimpleGroup G] :
    True := by
  sorry
