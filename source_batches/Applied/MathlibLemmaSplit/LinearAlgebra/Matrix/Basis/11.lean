import Mathlib

lemma Basis.toMatrix_sum_family
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (v w : κ → M) :
  e.toMatrix (fun j ↦ v j + w j) =
    e.toMatrix v + e.toMatrix w := by
  sorry
