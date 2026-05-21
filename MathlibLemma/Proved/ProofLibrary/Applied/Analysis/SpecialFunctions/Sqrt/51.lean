import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem sqrt_mem_closure_image_Ici (x : ℝ) :
    √x ∈ closure (Real.sqrt '' Set.Ici 0) := by
  have h1 : Real.sqrt '' Set.Ici (0 : ℝ) = Set.Ici (0 : ℝ) := by
    ext y
    simp only [Set.mem_image, Set.mem_setOf_eq, Set.mem_Ici]
    constructor
    · -- Assume y ∈ Real.sqrt '' Set.Ici (0 : ℝ)
      rintro ⟨a, ha, rfl⟩
      have h2 : 0 ≤ a := by
        simpa using ha
      have h3 : 0 ≤ Real.sqrt a := Real.sqrt_nonneg a
      linarith
    · -- Assume y ∈ Set.Ici (0 : ℝ)
      intro hy
      use (y ^ 2)
      constructor
      · -- Show that y^2 ≥ 0
        positivity
      · -- Show that √(y^2) = y
        have h4 : 0 ≤ y := by linarith
        have h5 : Real.sqrt (y ^ 2) = y := Real.sqrt_sq (show 0 ≤ y by linarith)
        linarith
  rw [h1]
  have h6 : √x ≥ 0 := by
    apply Real.sqrt_nonneg
  have h7 : (√x : ℝ) ∈ Set.Ici (0 : ℝ) := by
    simpa using h6
  have h8 : (√x : ℝ) ∈ closure (Set.Ici (0 : ℝ)) := by
    rw [show closure (Set.Ici (0 : ℝ)) = Set.Ici (0 : ℝ) by
      rw [IsClosed.closure_eq]
      apply isClosed_Ici
    ]
    exact h7
  exact h8
