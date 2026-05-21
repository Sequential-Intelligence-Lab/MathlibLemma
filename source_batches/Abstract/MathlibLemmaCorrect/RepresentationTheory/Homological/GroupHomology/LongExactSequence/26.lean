import Mathlib

lemma groupHomology.δ_add
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n : ℕ) (x y : groupHomology X.X₃ (n + 1)) :
    groupHomology.δ hX (n + 1) n rfl (x + y) =
      groupHomology.δ hX (n + 1) n rfl x +
      groupHomology.δ hX (n + 1) n rfl y := by
  sorry
