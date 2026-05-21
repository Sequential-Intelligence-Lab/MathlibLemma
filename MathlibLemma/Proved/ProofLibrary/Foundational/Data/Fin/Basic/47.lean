import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.range_eq_univ {n : ℕ} : (Set.range (fun k : Fin n => k) : Set (Fin n)) = Set.univ := by
  have h_subset₁ : Set.range (fun k : Fin n => k) ⊆ Set.univ := by
    intro x hx
    trivial
  
  have h_subset₂ : Set.univ ⊆ Set.range (fun k : Fin n => k) := by
    intro x _
    -- For any x : Fin n, we need to show that x is in the range of the identity function.
    -- Since the function is the identity, x is the image of itself.
    have h : x ∈ Set.range (fun k : Fin n => k) := by
      -- We can take y = x, and then (fun k : Fin n => k) y = x.
      refine' ⟨x, _⟩
      <;> simp
    exact h
  
  have h_main : Set.range (fun k : Fin n => k) = Set.univ := by
    apply Set.Subset.antisymm
    · -- Prove that Set.range (fun k : Fin n => k) ⊆ Set.univ
      exact h_subset₁
    · -- Prove that Set.univ ⊆ Set.range (fun k : Fin n => k)
      exact h_subset₂
  
  exact h_main
