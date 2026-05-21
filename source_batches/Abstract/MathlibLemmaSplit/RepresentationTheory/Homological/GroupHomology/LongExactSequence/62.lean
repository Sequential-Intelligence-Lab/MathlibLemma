import Mathlib

lemma groupHomology.δ_comp_H0_of_H1_zero
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X)
    (hH1 : groupHomology X.X₁ 1 = 0) :
    groupHomology.δ hX 1 0 rfl =
      0 := by
  sorry
