import Mathlib

lemma groupHomology.δ_injective_of_next_exact
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n : ℕ)
    (hex : Exact
      (groupHomology.δ hX (n + 1) n rfl)
      (groupHomology.map (MonoidHom.id G) X.f n)) :
    Function.Injective
      (groupHomology.δ hX (n + 1) n rfl) := by
  sorry
