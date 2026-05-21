import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.min_eq_right {n : ℕ} {i j : Fin n} (h : j ≤ i) : min i j = j := by
  have h_main : min i j = j := by
    by_cases h' : i ≤ j
    · -- Case: i ≤ j
      have h_eq : i = j := by
        -- Since j ≤ i and i ≤ j, we have i = j
        exact le_antisymm h' h
      -- Substitute i = j into min i j
      rw [h_eq]
      <;> simp [min_eq_left]
      <;>
      (try simp_all [Fin.ext_iff]) <;>
      (try omega)
    · -- Case: ¬ (i ≤ j)
      -- By definition of min, min i j = j
      simp [min_eq_right, h']
      <;>
      (try simp_all [Fin.ext_iff]) <;>
      (try omega)
  exact h_main
