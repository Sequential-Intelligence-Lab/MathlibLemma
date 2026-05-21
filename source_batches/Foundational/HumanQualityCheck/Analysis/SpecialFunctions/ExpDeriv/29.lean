import Mathlib

theorem Complex.hasDerivWithinAt_exp {s : Set ℂ} {z : ℂ} :
    HasDerivWithinAt Complex.exp (Complex.exp z) s z := by
  simpa [Complex.exp] using (Complex.hasDerivAt_exp z).hasDerivWithinAt
