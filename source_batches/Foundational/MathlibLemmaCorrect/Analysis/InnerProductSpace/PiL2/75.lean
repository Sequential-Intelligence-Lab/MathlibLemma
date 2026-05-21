import Mathlib

lemma EuclideanSpace.toEuclideanLin_injective
    {m n : Type*} [Fintype m] [Fintype n] :
    Function.Injective (Matrix.toEuclideanLin : Matrix m n 𝕜 → _) := by
  sorry
