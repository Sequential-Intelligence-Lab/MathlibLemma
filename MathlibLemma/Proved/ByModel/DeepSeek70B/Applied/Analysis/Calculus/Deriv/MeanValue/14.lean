import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma exists_cIn_Icc_with_deriv_eq_zero {f : ℝ → ℝ} {a b : ℝ}
    (hfc : ContinuousOn f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b))
    (hneq : f a = f b) (hab : a < b) :
    ∃ c ∈ Set.Ioo a b, deriv f c = 0 := by
  -- Apply Rolle's Theorem
  apply exists_deriv_eq_zero
  -- Verify the conditions for Rolle's Theorem
  <;> simp_all [Set.Ioo, Set.Icc]
  -- Use Aesop to handle the logical implications and conclude the proof
  <;> aesop