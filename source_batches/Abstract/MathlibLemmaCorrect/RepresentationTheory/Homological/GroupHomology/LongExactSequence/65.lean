import Mathlib

lemma groupHomology.inhomogeneousChains_eval_one
    {k G : Type _} [CommRing k] [Group G]
    (M : Rep k G) :
    ((inhomogeneousChains M).X 1) ≅ (Fin 1 → G) →₀ M.1 := by
  sorry
