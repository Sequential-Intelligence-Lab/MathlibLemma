import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.Gamma_shifted_fraction
    {p q : ℝ} (hp : 0 < p) (hq : -1 < q) :
    Real.Gamma ((q + p + 1) / p) =
      ((q + 1) / p) * Real.Gamma ((q + 1) / p) := by
  have h_pos : (q + 1) / p > 0 := by
    have h₁ : q + 1 > 0 := by linarith
    have h₂ : 0 < p := hp
    exact div_pos h₁ h₂
  
  have h_sum : (q + p + 1) / p = (q + 1) / p + 1 := by
    have h₁ : (q + p + 1) / p = (q + 1) / p + p / p := by
      have h₂ : (q + p + 1) / p = (q + 1 + p) / p := by ring_nf
      rw [h₂]
      have h₃ : (q + 1 + p) / p = (q + 1) / p + p / p := by
        field_simp [hp.ne']
        <;> ring_nf
        <;> field_simp [hp.ne']
        <;> ring_nf
      rw [h₃]
      <;> ring_nf
    have h₂ : p / p = 1 := by
      field_simp [hp.ne']
    rw [h₁, h₂]
    <;> ring_nf
  
  have h_main : Real.Gamma ((q + p + 1) / p) = ((q + 1) / p) * Real.Gamma ((q + 1) / p) := by
    rw [h_sum]
    have h₁ : Real.Gamma ((q + 1) / p + 1) = ((q + 1) / p) * Real.Gamma ((q + 1) / p) := by
      -- Apply the functional equation of the Gamma function
      have h₂ : (q + 1) / p > 0 := h_pos
      have h₃ : Real.Gamma ((q + 1) / p + 1) = ((q + 1) / p) * Real.Gamma ((q + 1) / p) := by
        rw [Real.Gamma_add_one (by linarith)]
        <;> ring_nf
      exact h₃
    rw [h₁]
  
  rw [h_main]
