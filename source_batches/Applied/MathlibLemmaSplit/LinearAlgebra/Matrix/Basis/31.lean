import Mathlib

lemma Basis.toMatrix_invertible_iff_isBasis
  {ι κ : Type*} {R M : Type*} [Field R]
  [AddCommGroup M] [Module R M] [Fintype ι] [DecidableEq ι]
  (e : Basis ι R M) (v : ι → M) :
  IsBasis R v ↔ IsUnit (e.toMatrix v).det := by
  sorry
