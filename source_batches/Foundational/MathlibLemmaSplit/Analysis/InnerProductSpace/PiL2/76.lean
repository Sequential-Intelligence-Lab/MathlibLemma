import Mathlib

lemma EuclideanSpace.toEuclideanLin_surjective
    {m n : Type*} [Fintype m] [Fintype n] :
    Function.Surjective (Matrix.toEuclideanLin : Matrix m n 𝕜 → _) := by
  sorry
