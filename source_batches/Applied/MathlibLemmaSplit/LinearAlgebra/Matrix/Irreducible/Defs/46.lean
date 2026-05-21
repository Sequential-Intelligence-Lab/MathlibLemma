import Mathlib

/-- If a nonnegative matrix has a strongly connected quiver, then its powers grow without
introducing zeros in new positions. -/
lemma Matrix.toQuiver_stronglyConnected_monotone_support
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n]
    {A : Matrix n n R}
    (hA : ∀ i j, 0 ≤ A i j)
    (h_conn : Quiver.IsSStronglyConnected (Matrix.toQuiver A)) :
    ∀ k ≥ 1,
      {ij : n × n | 0 < (A ^ k) ij.1 ij.2} ⊆
      {ij : n × n | 0 < (A ^ (k + 1)) ij.1 ij.2} := by
  sorry
