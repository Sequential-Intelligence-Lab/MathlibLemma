import Mathlib

open CategoryTheory

lemma groupHomology.δ0_identify_with_coinvariants
    {k G : Type _} [CommRing k] [Group G]
    {X : CategoryTheory.ShortComplex (Rep k G)}
    (hX : X.ShortExact) :
    True := by
  sorry