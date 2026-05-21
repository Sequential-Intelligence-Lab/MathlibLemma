import Mathlib

lemma Basis.toMatrix_neg_family
  {ι κ : Type*} {R M : Type*} [Ring R]
  [AddCommGroup M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (v : κ → M) :
  e.toMatrix (fun j ↦ - v j) =
    - e.toMatrix v := by
  sorry
