import Mathlib

lemma Basis.toMatrix_smul_right
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (v : κ → M) (A : Matrix κ κ R) :
  e.toMatrix (fun j ↦ ∑ k, A k j • v k) =
    (e.toMatrix v) ⬝ A := by
  sorry
