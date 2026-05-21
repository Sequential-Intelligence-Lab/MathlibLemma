import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Complex.orthonormalBasisOneI_inner_apply (z : ℂ) :
    (Inner.inner (𝕜 := ℝ) (Complex.orthonormalBasisOneI (0 : Fin 2)) z) = z.re := by
  have h1 : Complex.orthonormalBasisOneI (0 : Fin 2) = (1 : ℂ) := by
    simp [Complex.orthonormalBasisOneI]
  rw [h1]
  simp [Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im]