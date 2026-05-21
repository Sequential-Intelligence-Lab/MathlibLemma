import Mathlib

lemma inhomogeneousChains_finite_presentation
    {k G : Type _} [CommRing k] [Group G]
    {M : Rep k G}
    [hfin : Module.Finite k M.1] :
    ∀ n : ℕ, Module.Finite k ((inhomogeneousChains M).X n) := by
  sorry
