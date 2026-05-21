import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Complex.iteratedDeriv_exp (n : ℕ) :
    iteratedDeriv n Complex.exp = Complex.exp := by
  induction n with
  | zero =>
    -- Base case: when n = 0, the 0-th derivative of exp(x) is exp(x) itself.
    simp [iteratedDeriv_zero]
  | succ n ih =>
    -- Inductive step: assume the statement holds for n, prove it for n + 1.
    simp_all [iteratedDeriv_succ', Complex.deriv_exp]
    -- Simplify the expression using the inductive hypothesis and the fact that the derivative of exp(x) is exp(x).
    <;> simp_all [iteratedDeriv_succ', Complex.deriv_exp]
    -- Further simplification to confirm the expression matches the expected form.
    <;> simp_all [iteratedDeriv_succ', Complex.deriv_exp]