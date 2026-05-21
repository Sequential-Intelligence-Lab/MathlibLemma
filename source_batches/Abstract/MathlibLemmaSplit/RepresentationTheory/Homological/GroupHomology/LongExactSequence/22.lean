import Mathlib

lemma groupHomology.map_invariants_iso
    {k G : Type _} [CommRing k] [Group G]
    (M : Rep k G) (n : ℕ) :
    groupHomology M n ⟶
      groupHomology ((Rep.invariantsFunctor k G).obj M) n := by
  sorry
