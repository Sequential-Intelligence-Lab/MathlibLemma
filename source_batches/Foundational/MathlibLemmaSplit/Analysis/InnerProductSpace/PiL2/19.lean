import Mathlib

lemma EuclideanSpace.isometry_matrix_mul_left {m n : Type*}
    [Fintype m] [Fintype n] (A : Matrix m n 𝕜)
    (hA : Aᴴ ⬝ A = 1) :
    ∀ x y : EuclideanSpace 𝕜 n,
      dist (Matrix.toEuclideanLin A x) (Matrix.toEuclideanLin A y) = dist x y := by
  sorry
