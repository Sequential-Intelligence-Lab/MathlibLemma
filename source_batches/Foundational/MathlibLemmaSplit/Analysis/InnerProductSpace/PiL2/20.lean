import Mathlib

lemma EuclideanSpace.isometry_matrix_mul_right {m n : Type*}
    [Fintype m] [Fintype n] (A : Matrix m n 𝕜)
    (hA : A ⬝ Aᴴ = 1) :
    ∀ x y : EuclideanSpace 𝕜 n,
      dist (Matrix.toEuclideanLin A x) (Matrix.toEuclideanLin A y) = dist x y := by
  sorry
