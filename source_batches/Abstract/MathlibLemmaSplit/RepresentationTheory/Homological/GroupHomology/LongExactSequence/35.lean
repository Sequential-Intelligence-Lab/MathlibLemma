import Mathlib

lemma groupHomology.mapShortComplex₃_comm_f
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    {i j : ℕ} (hij : j + 1 = i) :
    (groupHomology.mapShortComplex₃ hX hij).f ≫
      groupHomology.map (MonoidHom.id G) X.f j =
    groupHomology.map (MonoidHom.id G) X.g i ≫
      (groupHomology.mapShortComplex₁ hX hij).f := by
  sorry
