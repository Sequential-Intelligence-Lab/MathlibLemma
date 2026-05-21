import Mathlib

/-- If an object has a transitive action of the Galois group on its fiber, then it is connected. -/
lemma connected_of_transitive_galois_action
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor φ]
    (X : C)
    (G : Type v) [Group G]
    (ρ : G →* Equiv.Perm (φ.obj X))
    (htrans : ∀ x y, ∃ g, ρ g x = y) :
    IsConnected X := by
  sorry
