import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem sqrt_image_Ici :
    Real.sqrt '' Set.Ici (0 : ℝ) = Set.Ici 0 := by
  ext y
  simp only [Set.mem_image, Set.mem_setOf_eq, Set.mem_Ici]
  constructor
  · -- Assume y ∈ Real.sqrt '' Set.Ici (0 : ℝ)
    rintro ⟨x, hx, h_eq⟩
    have h1 : 0 ≤ x := by simpa using hx
    have h2 : 0 ≤ y := by
      have h3 : 0 ≤ Real.sqrt x := Real.sqrt_nonneg x
      linarith [h_eq, h3]
    linarith
  · -- Assume y ≥ 0
    intro hy
    use y ^ 2
    constructor
    · -- Show that y^2 ≥ 0
      positivity
    · -- Show that sqrt(y^2) = y
      rw [Real.sqrt_sq (show 0 ≤ y by linarith)]