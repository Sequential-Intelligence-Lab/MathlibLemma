import Mathlib

lemma groupHomology.δ_comm_with_tower_of_rings
    {k k' G : Type _} [CommRing k] [CommRing k'] [Algebra k k']
    [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n : ℕ) :
    _root_.map
      (groupHomology.δ hX (n + 1) n rfl) =
    groupHomology.δ
      (k := k') (G := G)
      (X := X.map (Rep.restrictScalars k k')) (n + 1) n rfl := by
  sorry
