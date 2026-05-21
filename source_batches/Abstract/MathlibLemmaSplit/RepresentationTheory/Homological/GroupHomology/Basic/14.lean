import Mathlib

lemma HomologicalComplex.coinvariantsTensorObj_exact_of_exact
    {k G : Type*} [CommRing k] [Group G]
    {α : Type*} [AddRightCancelSemigroup α] [One α]
    (A : Rep k G) (P : ChainComplex (Rep k G) α)
    (i j k' : α)
    (h : P.ExactTriple i j k') :
    (HomologicalComplex.coinvariantsTensorObj (k:=k) (G:=G) A P).ExactTriple i j k' := by
  sorry
