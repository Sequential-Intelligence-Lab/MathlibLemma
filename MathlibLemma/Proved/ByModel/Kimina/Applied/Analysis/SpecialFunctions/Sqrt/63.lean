import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma sqrt_image_Ioi :
    Real.sqrt '' Set.Ioi (0 : ℝ) = Set.Ioi 0 := by
  ext y
  simp only [Set.mem_image, Set.mem_setOf_eq, Set.mem_Ioi]
  constructor
  · -- First, prove that if y ∈ sqrt '' (0, ∞), then y ∈ (0, ∞)
    rintro ⟨x, hx, rfl⟩
    have hx_pos : 0 < x := by simpa using hx
    have h1 : 0 < Real.sqrt x := by
      apply Real.sqrt_pos.mpr
      linarith
    linarith
  · -- Now, prove that if y ∈ (0, ∞), then y ∈ sqrt '' (0, ∞)
    intro hy
    have hy_pos : 0 < y := by simpa using hy
    use y ^ 2
    constructor
    · -- Show that y^2 > 0
      have h1 : 0 < y ^ 2 := by nlinarith
      simpa using h1
    · -- Show that sqrt(y^2) = y
      have h2 : Real.sqrt (y ^ 2) = y := by
        rw [Real.sqrt_sq (show 0 ≤ y by linarith)]
      linarith