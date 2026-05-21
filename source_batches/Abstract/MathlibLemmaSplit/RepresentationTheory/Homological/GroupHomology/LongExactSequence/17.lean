import Mathlib

lemma groupHomology.longExact_exact_triple
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n : ℕ) :
    Exact
      (groupHomology.map (MonoidHom.id G) X.f n)
      (groupHomology.map (MonoidHom.id G) X.g n) ∧
    Exact
      (groupHomology.map (MonoidHom.id G) X.g n)
      (groupHomology.δ hX (n + 1) n rfl) ∧
    Exact
      (groupHomology.δ hX (n + 1) n rfl)
      (groupHomology.map (MonoidHom.id G) X.f (n - 1)) := by
  sorry
