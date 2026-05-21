import Mathlib

lemma groupHomology.δ_exact_triple_with_maps₂
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n : ℕ) :
    Exact
      (groupHomology.δ hX (n + 1) n rfl)
      (groupHomology.map (MonoidHom.id G) X.f n) := by
  sorry
