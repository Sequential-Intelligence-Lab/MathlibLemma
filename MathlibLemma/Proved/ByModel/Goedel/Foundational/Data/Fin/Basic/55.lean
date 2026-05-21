import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.inf_univ_eq_zero {n : ℕ} [NeZero n] :
    sInf (Set.univ : Set (Fin n)) = 0 := by
  have h₀ : (0 : Fin n) ∈ (Set.univ : Set (Fin n)) := by
    trivial
  
  have h₁ : ∀ (x : Fin n), (0 : Fin n) ≤ x := by
    intro x
    exact Fin.zero_le x
  
  have h₂ : sInf (Set.univ : Set (Fin n)) = 0 := by
    have h₃ : sInf (Set.univ : Set (Fin n)) = 0 := by
      -- Use the property that the infimum of a set is the minimum element if the set is finite and nonempty
      have h₄ : IsLeast (Set.univ : Set (Fin n)) 0 := by
        refine' ⟨by simp [h₀], _⟩
        intro x _
        exact h₁ x
      -- Since 0 is the least element, the infimum is 0
      have h₅ : sInf (Set.univ : Set (Fin n)) = 0 := by
        rw [IsLeast.csInf_eq h₄]
        <;> simp [h₀]
      exact h₅
    exact h₃
  
  exact h₂