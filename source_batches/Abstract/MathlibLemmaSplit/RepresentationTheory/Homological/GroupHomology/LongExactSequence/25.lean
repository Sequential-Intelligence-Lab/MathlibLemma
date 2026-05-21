import Mathlib

lemma groupHomology.δ_smul
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n : ℕ) (a : k) (x : groupHomology X.X₃ (n + 1)) :
    groupHomology.δ hX (n + 1) n rfl (a • x) =
      a • groupHomology.δ hX (n + 1) n rfl x := by
  sorry
