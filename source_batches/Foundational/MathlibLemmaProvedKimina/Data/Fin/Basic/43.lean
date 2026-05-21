import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Fin.subsingleton_iff {n : ℕ} : Subsingleton (Fin n) ↔ n ≤ 1 := by
  constructor
  · -- Assume Subsingleton (Fin n), prove n ≤ 1
    intro h
    by_contra h2
    push_neg at h2
    have h3 : n > 1 := by omega
    have h6 : (∃ x y : Fin n, x ≠ y) := by
      have h7 : n > 1 := h3
      have h7' : 1 < n := by omega
      refine ⟨⟨0, by omega⟩, ⟨1, by omega⟩, ?_⟩
      intro h_eq
      simp [Fin.ext_iff] at h_eq
      all_goals omega
    rcases h6 with ⟨x, y, hne⟩
    have h_eq : x = y := Subsingleton.elim x y
    contradiction
  · -- Assume n ≤ 1, prove Subsingleton (Fin n)
    intro h
    have h2 : n = 0 ∨ n = 1 := by
      have h3 : n ≤ 1 := h
      omega
    rcases h2 with (r | r)
    · -- n = 0
      rw [r]
      exact inferInstance
    · -- n = 1
      rw [r]
      exact inferInstance