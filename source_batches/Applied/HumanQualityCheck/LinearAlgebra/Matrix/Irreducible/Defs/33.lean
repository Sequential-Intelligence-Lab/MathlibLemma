import Mathlib

/-- If a nonnegative matrix is reducible, then its quiver is not strongly connected.

We assume that there is already a `Quiver` structure on `n`, so that
`Quiver.Path i j` makes sense.

NOTE: As stated, this lemma cannot be proved in Mathlib.
`Matrix.IsIrreducible A` is defined using the specific quiver `Matrix.toQuiver A` (built from
the positive entries of `A`), whereas this statement quantifies over an arbitrary `[Quiver n]`.
Without an assumption relating the ambient `Quiver n` to `Matrix.toQuiver A`, there is no reason
the path existence `Nonempty (Quiver.Path i j)` should correspond to irreducibility of `A`.
The provable variant is obtained by taking `letI : Quiver n := Matrix.toQuiver A` and stating the
paths in that quiver. -/
lemma Matrix.not_isIrreducible_iff_not_stronglyConnected
    {n R : Type*} [Quiver n] [Ring R] [LinearOrder R]
    {A : Matrix n n R}
    (hA : ∀ i j, 0 ≤ A i j) :
    ¬ A.IsIrreducible ↔
      ∃ (i j : n), i ≠ j ∧
        (¬ Nonempty (Quiver.Path i j) ∨ ¬ Nonempty (Quiver.Path j i)) := by
  sorry
