import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Matrix

lemma dotProduct_self_nonneg
    {m : Type _} [Fintype m]
    (v : m → ℝ) :
    0 ≤ dotProduct v v := by
  have h1 : dotProduct v v = ∑ i : m, (v i) ^ 2 := by
    simp [dotProduct]
    <;> ring
  rw [h1]
  apply Finset.sum_nonneg
  intro i hi
  have h2 : 0 ≤ (v i) ^ 2 := by
    apply sq_nonneg
  simpa using h2