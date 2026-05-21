import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma isPreconnected_halfPlane_re_ge (σ : ℝ) :
    IsPreconnected {z : ℂ | σ ≤ z.re} := by
  have h_nonempty : ({z : ℂ | σ ≤ z.re} : Set ℂ).Nonempty := by
    refine' ⟨⟨σ, 0⟩, _⟩
    simp [Complex.ext_iff]
    <;> norm_num
    <;> linarith
  
  have h_convex : Convex ℝ {z : ℂ | σ ≤ z.re} := by
    refine' convex_iff_forall_pos.mpr _
    intro z hz w hw a b ha hb hab
    simp only [Set.mem_setOf_eq, Complex.ext_iff, Complex.add_re, Complex.add_im,
      Complex.smul_re, Complex.smul_im] at hz hw ⊢
    -- Simplify the goal to show that the real part of the convex combination is at least σ.
    have h₁ : σ ≤ z.re := hz
    have h₂ : σ ≤ w.re := hw
    have h₃ : 0 ≤ a := by linarith
    have h₄ : 0 ≤ b := by linarith
    have h₅ : a + b = 1 := hab
    -- Use the fact that the real part of the convex combination is a * z.re + b * w.re.
    have h₆ : a * z.re + b * w.re ≥ σ := by
      -- Prove that a * z.re + b * w.re ≥ σ using the given inequalities.
      have h₇ : a * z.re + b * w.re ≥ a * σ + b * σ := by
        nlinarith
      have h₈ : a * σ + b * σ = (a + b) * σ := by ring
      have h₉ : (a + b) * σ = σ := by
        rw [h₅]
        <;> ring
      nlinarith
    -- The imaginary part is not constrained, so we focus on the real part.
    simp_all [Complex.ext_iff]
    <;> norm_num at *
    <;> nlinarith
  
  have h_main : IsPreconnected {z : ℂ | σ ≤ z.re} := by
    apply h_convex.isPreconnected
    <;> exact h_nonempty
  
  exact h_main
