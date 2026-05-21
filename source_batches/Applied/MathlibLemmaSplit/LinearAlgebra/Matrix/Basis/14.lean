import Mathlib

lemma Basis.toMatrix_smul_family
  {ι κ : Type*} {R M : Type*} [Semiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (c : R) (v : κ → M) :
  e.toMatrix (fun j ↦ c • v j) =
    c • e.toMatrix v := by
  sorry
