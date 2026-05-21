import Mathlib

lemma groupHomology.δ_exact_triple_with_maps
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n : ℕ) :
    Exact
      (groupHomology.map (MonoidHom.id G) X.g (n + 1))
      (groupHomology.δ hX (n + 1) n rfl) := by
  sorry
