import Mathlib

lemma Basis.toMatrix_blockDiagonal
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M]
  (e : Basis ι R M) (v : Sum ι κ → M) :
  e.toMatrix (fun s ↦ v (Sum.inl s)) =
    (e.toMatrix (fun s ↦ v (Sum.inl s))) := by
  sorry
