import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.isLeast_zero {n : ℕ} [NeZero n] : IsLeast (Set.univ : Set (Fin n)) 0 := by
  have h_mem : (0 : Fin n) ∈ (Set.univ : Set (Fin n)) := by
    trivial
  
  have h_least : ∀ (x : Fin n), (0 : Fin n) ≤ x := by
    intro x
    simp [Fin.le_iff_val_le_val]
    <;>
    (try decide) <;>
    (try omega) <;>
    (try
      {
        have h : 0 < n := by
          have h₁ : n ≠ 0 := NeZero.ne n
          omega
        omega
      }) <;>
    (try
      {
        cases x with
        | mk val property =>
          simp_all [Fin.ext_iff]
          <;> omega
      })
    <;>
    (try
      {
        simp_all [Fin.ext_iff]
        <;> omega
      })
  
  have h_main : IsLeast (Set.univ : Set (Fin n)) 0 := by
    refine' ⟨h_mem, _⟩
    intro x _
    exact h_least x
  
  exact h_main