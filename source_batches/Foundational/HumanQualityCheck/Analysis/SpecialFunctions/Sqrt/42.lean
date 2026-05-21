import Mathlib

lemma differentiableOn_sqrt_compl_zero :
    DifferentiableOn ℝ Real.sqrt {x : ℝ | x ≠ 0} := by
  intro x hx
  apply DifferentiableAt.differentiableWithinAt
  apply DifferentiableAt.sqrt
  · exact differentiableAt_id
  · exact hx
