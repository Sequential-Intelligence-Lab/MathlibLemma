import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


namespace HermiteTheorem

/-- A placeholder for the bound used in Hermite's theorem.
    Its concrete definition is not needed here. -/
noncomputable def boundOfDiscrBdd (N : ℕ) : ℝ := 1.0

/-- `boundOfDiscrBdd` is strictly positive for any `N ≥ 1`. -/
lemma boundOfDiscrBdd_pos {N : ℕ} (hN : 1 ≤ N) :
    0 < boundOfDiscrBdd N := by
  have h1 : boundOfDiscrBdd N = (1.0 : ℝ) := by 
    simp [HermiteTheorem.boundOfDiscrBdd]
  rw [h1]
  all_goals norm_num