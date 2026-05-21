import Mathlib

theorem Complex.deriv_exp_im :
    deriv (fun t : ℝ => Complex.exp (Complex.I * t)) =
      fun t => Complex.I * Complex.exp (Complex.I * t) := by
  sorry
