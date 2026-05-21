import Mathlib

lemma HomologicalComplex.coinvariantsTensorObj_d
    {k G : Type*} [CommRing k] [Group G]
    {α : Type*} [AddRightCancelSemigroup α] [One α]
    (A : Rep k G) (P : ChainComplex (Rep k G) α)
    (i j : α) :
    (HomologicalComplex.coinvariantsTensorObj (k:=k) (G:=G) A P).d i j =
      ((Rep.coinvariantsTensor k G).obj A).map (P.d i j) := by
  sorry
