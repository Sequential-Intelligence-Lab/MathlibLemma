import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma inner_neg_right_real {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E] (x y : E) :
    inner ℝ x (-y) = - inner ℝ x y := by 
  have h1 : inner ℝ x (-y) = (-1 : ℝ) * inner ℝ x y := by
    have h_eq1 : (-y : E) = (-1 : ℝ) • y := by
      simp
    rw [h_eq1]
    rw [inner_smul_right]
    all_goals ring
  rw [h1]
  all_goals ring