import Mathlib

lemma groupHomology.δ_surjective_of_prev_exact
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n : ℕ)
    (hex : Exact
      (groupHomology.map (MonoidHom.id G) X.g (n + 1))
      (groupHomology.δ hX (n + 2) (n + 1) rfl)) :
    Function.Surjective
      (groupHomology.δ hX (n + 1) n rfl) := by
  sorry
