import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open scoped RealInnerProductSpace

lemma EuclideanSpace.inner_single_right_real
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    (i : ι) (a : ℝ) (v : EuclideanSpace ℝ ι) :
    ⟪v, EuclideanSpace.single i a⟫ = v i * a := by
  simp [inner, EuclideanSpace.single_apply, Finset.sum_mul, mul_comm]
  all_goals
    try {
      have h2 : ∑ j : ι, v j * (if j = i then a else (0 : ℝ)) = v i * a := by
        have h7 : ∀ j : ι, v j * (if j = i then a else (0 : ℝ)) = if j = i then v j * a else (0 : ℝ) := by
          intro j
          split_ifs <;> simp
        simp_rw [h7]
        simp
      linarith
    }
