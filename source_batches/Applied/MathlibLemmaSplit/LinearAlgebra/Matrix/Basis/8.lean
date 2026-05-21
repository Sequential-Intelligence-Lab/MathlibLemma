import Mathlib

lemma Basis.toMatrix_equivFun_toMatrix
  {ι : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  e.toMatrix (e.equivFun.symm) = 1 := by
  sorry
