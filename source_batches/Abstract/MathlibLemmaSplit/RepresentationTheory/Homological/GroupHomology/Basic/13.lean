import Mathlib

lemma HomologicalComplex.coinvariantsTensorObj_X
    {k G : Type*} [CommRing k] [Group G]
    {α : Type*} [AddRightCancelSemigroup α] [One α]
    (A : Rep k G) (P : ChainComplex (Rep k G) α)
    (i : α) :
    (HomologicalComplex.coinvariantsTensorObj (k:=k) (G:=G) A P).X i ≅
      ((Rep.coinvariantsTensor k G).obj A).obj (P.X i) := by
  sorry
