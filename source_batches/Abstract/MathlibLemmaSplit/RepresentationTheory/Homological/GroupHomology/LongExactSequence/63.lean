import Mathlib

lemma groupHomology.δ_comp_H1_of_H2_zero
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X)
    (hH2 : groupHomology X.X₁ 2 = 0) :
    groupHomology.δ hX 2 1 rfl =
      0 := by
  sorry
