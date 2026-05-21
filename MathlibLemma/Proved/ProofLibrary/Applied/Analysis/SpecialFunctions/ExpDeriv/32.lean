import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Complex.deriv_exp_mul (c : ℂ) :
    deriv (fun z => Complex.exp (c * z)) = fun z => c * Complex.exp (c * z) := by
  have h_main : ∀ (z : ℂ), deriv (fun z : ℂ => Complex.exp (c * z)) z = c * Complex.exp (c * z) := by
    intro z
    have h1 : HasDerivAt (fun z : ℂ => c * z) c z := by
      simpa using (hasDerivAt_id z).const_mul c
    have h2 : HasDerivAt (fun z : ℂ => Complex.exp (c * z)) (Complex.exp (c * z) * c) z := by
      have h3 : HasDerivAt (fun z : ℂ => c * z) c z := h1
      have h4 : HasDerivAt (fun w : ℂ => Complex.exp w) (Complex.exp (c * z)) (c * z) := by
        simpa using Complex.hasDerivAt_exp (c * z)
      have h5 : HasDerivAt (fun z : ℂ => Complex.exp (c * z)) (Complex.exp (c * z) * c) z := by
        -- Apply the chain rule to get the derivative of exp(c * z)
        have h6 : HasDerivAt (fun z : ℂ => c * z) c z := h3
        have h7 : HasDerivAt (fun w : ℂ => Complex.exp w) (Complex.exp (c * z)) (c * z) := h4
        -- Use the chain rule to combine the derivatives
        have h8 : HasDerivAt (fun z : ℂ => Complex.exp (c * z)) (Complex.exp (c * z) * c) z := HasDerivAt.comp z h7 h6
        exact h8
      exact h5
    -- Since the derivative exists, we can use it to find the deriv
    have h9 : deriv (fun z : ℂ => Complex.exp (c * z)) z = Complex.exp (c * z) * c := by
      apply HasDerivAt.deriv
      exact h2
    -- Use the commutativity of multiplication in ℂ to match the desired form
    have h10 : Complex.exp (c * z) * c = c * Complex.exp (c * z) := by
      ring_nf
      <;> simp [Complex.ext_iff, Complex.mul_re, Complex.mul_im, mul_comm]
      <;> ring_nf
      <;> simp_all [Complex.ext_iff, Complex.exp_re, Complex.exp_im]
      <;> norm_num
      <;> linarith
    rw [h9, h10]
  
  have h_final : deriv (fun z => Complex.exp (c * z)) = fun z => c * Complex.exp (c * z) := by
    funext z
    rw [h_main z]
    <;> simp_all
    <;> ring_nf
    <;> simp_all [Complex.ext_iff, Complex.exp_re, Complex.exp_im]
    <;> norm_num
    <;> linarith
  
  exact h_final
