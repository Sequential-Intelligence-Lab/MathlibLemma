import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Real

theorem algebra_5327 {f : ℝ → ℝ} (hf : f = fun x => (x ^ 2 + 1) * Real.sin x) :
    deriv f = fun x => 2 * x * Real.sin x + (x ^ 2 + 1) * Real.cos x := by
  rw [hf]
  funext x
  simp [deriv_mul, deriv_add, deriv_pow, deriv_id'', mul_comm, Real.deriv_sin]
  all_goals
    ring_nf
    <;> field_simp
    all_goals try ring
