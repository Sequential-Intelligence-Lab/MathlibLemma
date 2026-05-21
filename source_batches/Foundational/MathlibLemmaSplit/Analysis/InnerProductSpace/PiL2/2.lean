import Mathlib

lemma EuclideanSpace.inner_single_single {ι : Type*} [Fintype ι] [DecidableEq ι]
    (i j : ι) (a b : 𝕜) :
    ⟪EuclideanSpace.single i a, EuclideanSpace.single j b⟫ =
      if i = j then conj a * b else 0 := by
  sorry
