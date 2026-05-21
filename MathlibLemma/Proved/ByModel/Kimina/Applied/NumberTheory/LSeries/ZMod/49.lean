import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem riemannZeta_deriv_at_0 :
    deriv riemannZeta 0 =
      -Complex.log (2 * π) / 2 := by
  sorry