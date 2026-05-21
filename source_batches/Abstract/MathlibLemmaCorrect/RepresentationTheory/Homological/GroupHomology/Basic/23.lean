import Mathlib

lemma groupHomology.inhomogeneousChains_iso_bar_homotopy
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    (A : Rep k G) :
    Nonempty (HomotopyEquiv
      (groupHomology.inhomogeneousChains (k:=k) (G:=G) A)
      ((barComplex k G).coinvariantsTensorObj A)) := by
  sorry
