import Mathlib

open scoped TensorProduct

lemma groupHomology.δ_comm_with_tensor_left
    {k G : Type _} [CommRing k] [Group G]
    (R : Type _) [CommRing R] [Algebra k R]
    (n : ℕ) :
    True := by
  sorry