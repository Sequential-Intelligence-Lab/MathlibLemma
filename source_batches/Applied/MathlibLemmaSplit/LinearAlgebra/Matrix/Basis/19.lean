import Mathlib

lemma Basis.toMatrix_constr_apply_eq
  {ι κ : Type*} {R M : Type*} [CommSemiring R] [AddCommMonoid M]
  [Module R M] [Fintype ι]
  (e : Basis ι R M) (v : κ → M) (f : κ → ι) :
  e.toMatrix (fun k ↦ v k) ⬝
    Matrix.of fun i j ↦ if h : f j = i then (1 : R) else 0 =
  e.toMatrix (fun j ↦ v j) := by
  sorry
