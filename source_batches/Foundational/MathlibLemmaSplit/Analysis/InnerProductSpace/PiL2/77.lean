import Mathlib

lemma EuclideanSpace.toEuclideanLin_isometry
    {n : Type*} [Fintype n] :
    Isometry (Matrix.toEuclideanLin : Matrix n n 𝕜 → _) := by
  sorry
