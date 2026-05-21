import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {E : Type _} [NormedAddCommGroup E] [NormedSpace ℝ E]

theorem taylorWithinEval_eq_f_plus_remainder
    (f : ℝ → E) (n : ℕ) (s : Set ℝ) (x₀ x : ℝ) :
    f x = taylorWithinEval f n s x₀ x +
      (f x - taylorWithinEval f n s x₀ x) := by
  all_goals try simp
  all_goals try ring