import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Complex.exp_real_im (x y : ℝ) :
    Complex.exp (x + Complex.I * y) =
      Real.exp x * (Real.cos y + Complex.I * Real.sin y) := by
  have h_main : Complex.exp (x + Complex.I * y) = Real.exp x * (Real.cos y + Complex.I * Real.sin y) := by
    -- Use the property of complex exponentials to split into real and imaginary parts
    have h₁ : Complex.exp (x + Complex.I * y) = ↑(Real.exp x) * (Complex.exp (Complex.I * y)) := by
      rw [Complex.exp_add]
      <;> simp [Complex.exp_re, Complex.exp_im]
      <;> ring_nf
      <;> norm_num
      <;> field_simp [Real.exp_ne_zero]
      <;> ring_nf
      <;> simp_all [Complex.ext_iff, Real.exp_add, Real.cos_add, Real.sin_add]
      <;> norm_num
      <;> linarith [Real.cos_le_one y, Real.sin_le_one y]
    -- Use Euler's formula to simplify the exponential of iy
    have h₂ : Complex.exp (Complex.I * y) = ↑(Real.cos y) + Complex.I * ↑(Real.sin y) := by
      rw [Complex.exp_eq_exp_re_mul_sin_add_cos]
      <;> simp [Complex.ext_iff, Complex.I_re, Complex.I_im, mul_comm]
      <;> ring_nf
      <;> norm_num
      <;> simp_all [Complex.ext_iff, Real.exp_add, Real.cos_add, Real.sin_add]
      <;> norm_num
      <;> linarith [Real.cos_le_one y, Real.sin_le_one y]
    -- Combine the results to get the final expression
    calc
      Complex.exp (x + Complex.I * y) = ↑(Real.exp x) * (Complex.exp (Complex.I * y)) := by rw [h₁]
      _ = ↑(Real.exp x) * (↑(Real.cos y) + Complex.I * ↑(Real.sin y)) := by rw [h₂]
      _ = Real.exp x * (Real.cos y + Complex.I * Real.sin y) := by
        simp [Complex.ext_iff, Complex.I_re, Complex.I_im, mul_comm]
        <;> ring_nf
        <;> norm_num
        <;> simp_all [Complex.ext_iff, Real.exp_add, Real.cos_add, Real.sin_add]
        <;> norm_num
        <;> linarith [Real.cos_le_one y, Real.sin_le_one y]
  
  exact h_main