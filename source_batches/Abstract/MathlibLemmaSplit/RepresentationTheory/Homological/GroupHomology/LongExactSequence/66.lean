import Mathlib

lemma groupHomology.inhomogeneousChains_eval_two
    {k G : Type _} [CommRing k] [Group G]
    (M : Rep k G) :
    ((inhomogeneousChains M).X 2) ≅ (Fin 2 → G) →₀ M.1 := by
  sorry
