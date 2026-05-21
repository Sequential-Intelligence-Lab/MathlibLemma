import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Complex.deriv_exp_sub (a : ℂ) :
    deriv (fun z => Complex.exp (z - a)) = fun z => Complex.exp (z - a) := by
  funext z
  have h1 : Complex.exp (z - a) = Complex.exp z * Complex.exp (-a) := by
    rw [show z - a = z + (-a : ℂ) by ring]
    rw [← Complex.exp_add]
  have eq1 : deriv (fun (w : ℂ) => Complex.exp (w - a)) z = Complex.exp (z - a) := by
    have h2 : (fun (w : ℂ) => Complex.exp (w - a)) = fun (w : ℂ) => Complex.exp w * Complex.exp (-a) := by
      funext w
      have h3 : Complex.exp (w - a) = Complex.exp w * Complex.exp (-a) := by
        rw [show w - a = w + (-a : ℂ) by ring]
        rw [← Complex.exp_add]
      exact h3
    rw [h2]
    simp [Complex.deriv_exp, mul_comm]
    all_goals try { 
      rw [h1]
      all_goals try { 
        ring_nf
      }
    }
  exact eq1