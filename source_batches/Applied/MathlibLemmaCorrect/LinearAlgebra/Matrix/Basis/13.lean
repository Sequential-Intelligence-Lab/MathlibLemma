import Mathlib

lemma Basis.toMatrix_sub_family
  {ι κ : Type*} {R M : Type*} [Ring R]
  [AddCommGroup M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (v w : κ → M) :
  e.toMatrix (fun j ↦ v j - w j) =
    e.toMatrix v - e.toMatrix w := by
  sorry
