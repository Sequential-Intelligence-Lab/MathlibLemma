import Mathlib

lemma inhomogeneousChains_exact_of_repExact
    {k G : Type _} [CommRing k] [Group G]
    {X Y Z : Rep k G}
    (f : X ⟶ Y) (g : Y ⟶ Z)
    (hfg : f ≫ g = 0)
    (hex : ∀ n, Function.Surjective
      ((inhomogeneousChains X).d (n + 1) n)) :
    Exact f g := by
  sorry
