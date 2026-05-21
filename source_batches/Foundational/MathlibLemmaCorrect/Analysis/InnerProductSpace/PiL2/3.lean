import Mathlib

lemma EuclideanSpace.inner_single_single_real {ι : Type*} [Fintype ι] [DecidableEq ι]
    (i j : ι) (a b : ℝ) :
    ⟪EuclideanSpace.single i a, EuclideanSpace.single j b⟫_ℝ =
      if i = j then a * b else 0 := by
  sorry
