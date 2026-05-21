import Mathlib

-- 14. Additional low-degree explicit descriptions

lemma groupHomology.H0_is_coinvariants
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) :
    Nonempty (groupHomology A 0 ≅
      ModuleCat.of k (A.V ⧸ Submodule.span k {a | ∃ g : G, A.ρ g a - a = 0})) := by
  sorry
