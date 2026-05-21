import Mathlib

lemma groupHomology.mapShortComplex₁_comm_g
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    {i j : ℕ} (hij : j + 1 = i) :
    (groupHomology.mapShortComplex₁ hX hij).g ≫
      groupHomology.map (MonoidHom.id G) X.g j =
    groupHomology.map (MonoidHom.id G) X.f i ≫
      (groupHomology.mapShortComplex₃ hX hij).g := by
  sorry
