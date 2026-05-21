import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Real.rpow_log_base (a x : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hx : 0 < x) :
    a ^ (log x / log a) = x := by
  have h1 : a ^ (log x / log a) = x := by
    have h2 : logb a x = log x / log a := by
      rw [Real.logb]
      all_goals
        try linarith
        all_goals
          try tauto
    have h3 : a ^ (log x / log a) = a ^ (logb a x) := by
      rw [show log x / log a = logb a x by linarith [h2]]
    have h4 : a ^ (logb a x) = x := by
      rw [Real.rpow_logb]
      all_goals
        try linarith
        all_goals
          try tauto
    rw [h3]
    exact h4
  exact h1