import Mathlib

lemma HomologicalComplex.coinvariantsTensorObj_homology
    {k G : Type*} [CommRing k] [Group G]
    {α : Type*} [AddRightCancelSemigroup α] [One α]
    (A : Rep k G) (P : ChainComplex (Rep k G) α)
    (n : α) :
    (HomologicalComplex.coinvariantsTensorObj (k:=k) (G:=G) A P).homology n ≅
      ((Rep.coinvariantsTensor k G).obj A).obj (P.homology n) := by
  sorry
