import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

namespace HermiteTheorem

noncomputable def boundOfDiscrBdd (N : ℕ) : ℝ := 1.0

lemma boundOfDiscrBdd_pos {N : ℕ} (hN : 1 ≤ N) :
    0 < boundOfDiscrBdd N := by
  have h₁ : boundOfDiscrBdd N = (1 : ℝ) := by
    simp [boundOfDiscrBdd]
    <;> norm_num
    <;> rfl
  
  have h₂ : 0 < boundOfDiscrBdd N := by
    rw [h₁]
    norm_num
  
  exact h₂
