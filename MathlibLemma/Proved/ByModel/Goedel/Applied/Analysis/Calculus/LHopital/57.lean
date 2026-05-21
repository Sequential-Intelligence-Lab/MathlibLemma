import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma nhdsWithin_Icc_eq_nhdsWithin_interval
    {a b x : ℝ} (hx : x ∈ Set.Icc a b) :
    nhdsWithin x (Set.Icc a b) = nhdsWithin x (Set.uIcc a b) := by
  have h_ab : a ≤ b := by
    have h₁ : a ≤ x := hx.1
    have h₂ : x ≤ b := hx.2
    linarith
  
  have h_sets_eq : Set.Icc a b = Set.uIcc a b := by
    rw [Set.uIcc]
    -- Since a ≤ b, we have min a b = a and max a b = b
    have h₁ : min a b = a := by
      rw [min_eq_left h_ab]
    have h₂ : max a b = b := by
      rw [max_eq_right h_ab]
    rw [h₁, h₂]
    <;>
    simp [Set.Icc]
    <;>
    aesop
  
  have h_main : nhdsWithin x (Set.Icc a b) = nhdsWithin x (Set.uIcc a b) := by
    rw [h_sets_eq]
  
  exact h_main