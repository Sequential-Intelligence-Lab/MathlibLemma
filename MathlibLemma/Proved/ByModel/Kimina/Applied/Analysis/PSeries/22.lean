import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


namespace ENNReal

lemma tsum_schlomilch_ge_nonneg
    {u : ℕ → ℕ} {f : ℕ → ℝ≥0∞} :
    0 ≤ ∑' k, ((u (k + 1) - u k : ℕ) : ℝ≥0∞) * f (u k) := by
  apply tsum_nonneg
  intro k
  have h1 : (0 : ℝ≥0∞) ≤ ((u (k + 1) - u k : ℕ) : ℝ≥0∞) * f (u k) := by
    positivity
  simpa using h1

end ENNReal