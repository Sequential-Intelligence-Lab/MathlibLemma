import Mathlib

lemma groupHomology.δ_comp_H0_map
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X) :
    groupHomology.δ hX 1 0 rfl ≫
      groupHomology.map (MonoidHom.id G) X.f 0 = 0 := by
  sorry
