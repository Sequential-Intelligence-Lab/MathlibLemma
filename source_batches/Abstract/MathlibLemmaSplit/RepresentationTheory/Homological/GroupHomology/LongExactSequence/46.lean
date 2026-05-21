import Mathlib

lemma groupHomology.δ1_trivial_representation
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (ModuleCat k)}
    (hX : ShortExact X) :
    groupHomology.δ
      (k := k) (G := G)
      (X := (X.map (Rep.trivial k G)))
      2 1 rfl = 0 := by
  sorry
