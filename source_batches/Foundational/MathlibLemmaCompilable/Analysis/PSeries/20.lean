import Mathlib

open scoped BigOperators
open ENNReal

namespace ENNReal

lemma summable_of_le_tsum_schlomilch
    {u : ℕ → ℕ} {f g : ℕ → ℝ≥0∞}
    (h : ∑' k, f k ≤ ∑' k, (u (k + 1) - u k) * g (u k))
    (hg : Summable fun k : ℕ => (u (k + 1) - u k) * g (u k)) :
    Summable f := by
  sorry

end ENNReal