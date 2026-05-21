import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

lemma Complex.integral_boundary_rect_conj_symm
    (f : ℂ → E) (z w : ℂ) :
    (∫ x : ℝ in z.re..w.re, f (x + z.im * Complex.I)) =
      (∫ x : ℝ in z.re..w.re, f ((x : ℂ) + z.im * Complex.I)) := by
  have h_main : (∫ x : ℝ in z.re..w.re, f (x + z.im * Complex.I)) = (∫ x : ℝ in z.re..w.re, f ((x : ℂ) + z.im * Complex.I)) := by
    congr
    <;> ext x
    <;> simp [Complex.ext_iff, Complex.ofReal_add, Complex.ofReal_mul, Complex.ofReal_ofNat]
    <;> norm_num
    <;> ring_nf
    <;> simp_all [Complex.ext_iff]
    <;> norm_num
    <;> linarith
  exact h_main