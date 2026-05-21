import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Complex.exp_eq_exp_iff_eq_add_period (z w : ℂ) :
    Complex.exp z = Complex.exp w ↔ ∃ k : ℤ, z = w + (2 * Real.pi * Complex.I) * k := by
  constructor
  · -- Assume `exp z = exp w`, prove `∃ k : ℤ, z = w + (2 * Real.pi * Complex.I) * k`.
    intro h
    have h1 : Complex.exp (z - w) = 1 := by
      have h2 : Complex.exp (z - w) = Complex.exp z * Complex.exp (-w) := by
        rw [show z - w = z + (-w) by ring]
        rw [Complex.exp_add]
      rw [h2]
      have h3 : Complex.exp (-w) = (Complex.exp w)⁻¹ := by
        simp [Complex.exp_neg]
      rw [h3]
      rw [show Complex.exp z = Complex.exp w by exact_mod_cast h]
      field_simp [show Complex.exp w ≠ 0 by
        apply Complex.exp_ne_zero
      ]
    have h14 : ∃ k : ℤ, (z - w) = (k : ℂ) * (2 * Real.pi * Complex.I) := by
      have h13 : Complex.exp (z - w) = 1 := h1
      rw [Complex.exp_eq_one_iff] at h13
      exact h13
    rcases h14 with ⟨k, hk⟩
    use k
    calc
      z = w + (z - w) := by ring
      _ = w + (k : ℂ) * (2 * Real.pi * Complex.I) := by 
        rw [show (z - w) = (k : ℂ) * (2 * Real.pi * Complex.I) by exact_mod_cast hk]
      _ = w + (2 * Real.pi * Complex.I) * k := by 
        ring_nf
  · -- Assume ∃ k : ℤ, z = w + (2 * Real.pi * Complex.I) * k, prove exp z = exp w
    rintro ⟨k, hk⟩
    have h1 : z = w + (2 * Real.pi * Complex.I) * (k : ℂ) := by
      simpa using hk
    have h2 : Complex.exp z = Complex.exp w := by
      rw [show z = w + (2 * Real.pi * Complex.I) * (k : ℂ) by exact_mod_cast h1]
      have h3 : Complex.exp (w + (2 * Real.pi * Complex.I) * (k : ℂ)) = Complex.exp w * Complex.exp ((2 * Real.pi * Complex.I) * (k : ℂ)) := by
        rw [Complex.exp_add]
      rw [h3]
      have h4 : Complex.exp ((2 * Real.pi * Complex.I) * (k : ℂ)) = 1 := by
        have h6 : Complex.exp (2 * Real.pi * Complex.I) = 1 := by
          rw [Complex.exp_two_pi_mul_I]
        have h10 : Complex.exp ((k : ℂ) * (2 * Real.pi * Complex.I)) = 1 := by
          have h11 : Complex.exp ((k : ℂ) * (2 * Real.pi * Complex.I)) = (Complex.exp (2 * Real.pi * Complex.I)) ^ k := by
            simp [pow_succ, pow_zero, mul_add, Complex.ext_iff, Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im]
          have h12 : Complex.exp (2 * Real.pi * Complex.I) = 1 := h6
          rw [h11, h12]
          all_goals simp
        have h8 : Complex.exp ((2 * Real.pi * Complex.I) * (k : ℂ)) = Complex.exp ((k : ℂ) * (2 * Real.pi * Complex.I)) := by 
          ring_nf
        rw [h8]
        exact h10
      rw [h4]
      all_goals ring
    exact h2