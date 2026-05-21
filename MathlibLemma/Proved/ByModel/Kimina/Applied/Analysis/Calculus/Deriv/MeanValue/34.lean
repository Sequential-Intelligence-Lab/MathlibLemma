import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma deriv_mul_eq_zero_of_localExtrema {f : ℝ → ℝ} {x : ℝ}
    (hmax : IsLocalMax f x ∨ IsLocalMin f x)
    (hfd : HasDerivAt f (deriv f x) x) :
    deriv f x = 0 := by
  rcases hmax with h | h
  · -- Case where f has a local max at x
    apply h.deriv_eq_zero
    all_goals try { 
      apply hfd.differentiableAt
    }
  · -- Case where f has a local min at x
    apply h.deriv_eq_zero
    all_goals try { 
      apply hfd.differentiableAt
    }