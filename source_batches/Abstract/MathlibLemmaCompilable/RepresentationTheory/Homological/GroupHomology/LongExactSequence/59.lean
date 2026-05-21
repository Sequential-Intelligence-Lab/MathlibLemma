import Mathlib

open CategoryTheory

lemma groupHomology.δ_compat_with_change_of_ring
    {k k' G : Type _} [CommRing k] [CommRing k']
    [Algebra k k'] [Group G]
    {X : ShortComplex (C := Rep k G)} (hX : X.ShortExact) (n : ℕ) :
    True := by
  sorry