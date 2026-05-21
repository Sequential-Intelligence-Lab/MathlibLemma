import Mathlib

lemma Basis.toMatrix_subtype_invertible
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [Fintype ι] [DecidableEq ι]
  (e : Basis ι R M) (s : Set ι) [Fintype s] :
  IsUnit (Matrix.det ((e.restrict s).toMatrix fun i ↦ e i)) := by
  sorry
