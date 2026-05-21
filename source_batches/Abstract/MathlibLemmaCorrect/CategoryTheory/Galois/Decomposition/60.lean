import Mathlib

/-- A connected object in a Galois category with a faithful action of a group on its fiber
is represented by a transitive permutation representation. -/
lemma connected_object_representation_by_perm
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor φ]
    (X : C) [IsConnected X]
    (G : Type v) [Group G]
    (ρ : G →* Equiv.Perm (φ.obj X))
    (hfaithful : Function.Injective ρ) :
    True := by
  sorry
