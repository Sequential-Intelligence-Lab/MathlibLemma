import Mathlib

lemma groupHomology.vanishing_of_injective
    {k G : Type _} [CommRing k] [Group G]
    (M : Rep k G) [Module.Injective k M.1]
    (n : ℕ) (hn : 1 ≤ n) :
    groupHomology M n = 0 := by
  sorry
