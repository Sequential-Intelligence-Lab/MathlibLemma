import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
theorem lemma_1 {f : ℝ → ℝ} (x : ℝ) (h : IsLocalMax f x) : deriv f x ≤ 0 := by
  have h3 : deriv f x = 0 := by
    apply h.deriv_eq_zero
  rw [h3]
  all_goals norm_num

lemma nhdsWithin_Icc_eq_nhdsWithin_interval
    {a b x : ℝ} (hx : x ∈ Set.Icc a b) :
    nhdsWithin x (Set.Icc a b) = nhdsWithin x (Set.uIcc a b) := by
  rcases hx with ⟨h1, h2⟩
  have h3 : Set.Icc a b = Set.uIcc a b := by
    have h4 : a ≤ b := by linarith
    have h5 : Set.uIcc a b = Set.Icc (min a b) (max a b) := by rfl
    rw [h5]
    have h6 : min a b = a := by
      apply min_eq_left
      linarith
    have h7 : max a b = b := by
      apply max_eq_right
      linarith
    rw [h6, h7]
  rw [h3]