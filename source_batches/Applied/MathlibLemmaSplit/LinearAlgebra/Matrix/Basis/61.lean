import Mathlib

lemma Basis.toMatrix_map_smul
  {ι : Type*} {R S M : Type*} [CommSemiring R] [Semiring S]
  [Algebra R S] [AddCommMonoid M] [Module S M]
  (b : Basis ι R S) (c : R) (v : ι → S) :
  b.toMatrix (fun i ↦ (algebraMap R S c) * v i) =
    (Algebra.leftMulMatrix b (algebraMap R S c)) ⬝ b.toMatrix v := by
  sorry
