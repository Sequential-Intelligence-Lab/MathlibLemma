import Mathlib

lemma groupHomology.δ_comm_with_tensor_left
    {k G : Type _} [CommRing k] [Group G]
    (R : Type _) [Semiring R] [Algebra k R]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n : ℕ) :
    (LinearMap.baseChange k R).map
      (groupHomology.δ hX (n + 1) n rfl) =
    groupHomology.δ
      (k := R) (G := G)
      (X := X.map (Rep.baseChange k R)) (n + 1) n rfl := by
  sorry
