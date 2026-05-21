import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.image_val_univ {n : ℕ} :
    (Set.image (fun i : Fin n => (i.val : ℕ)) Set.univ) = {k | k < n} := by
  have h_subset₁ : (Set.image (fun i : Fin n => (i.val : ℕ)) Set.univ) ⊆ {k | k < n} := by
    intro x hx
    rw [Set.mem_image] at hx
    rcases hx with ⟨i, _, rfl⟩
    -- Since i is a Fin n, we have i.val < n
    have h : (i.val : ℕ) < n := i.is_lt
    -- Therefore, x = i.val < n
    exact h
  
  have h_subset₂ : {k | k < n} ⊆ (Set.image (fun i : Fin n => (i.val : ℕ)) Set.univ) := by
    intro x hx
    -- For any x < n, we need to find an element in Fin n whose value is x
    have h : x < n := hx
    -- We can use the element ⟨x, h⟩ in Fin n
    have h₁ : x ∈ Set.image (fun i : Fin n => (i.val : ℕ)) Set.univ := by
      -- Show that x is in the image set
      have h₂ : (⟨x, h⟩ : Fin n) ∈ (Set.univ : Set (Fin n)) := by trivial
      have h₃ : (fun i : Fin n => (i.val : ℕ)) (⟨x, h⟩ : Fin n) = x := by
        simp [Fin.val_mk]
      -- Therefore, x is in the image set
      refine' Set.mem_image_of_mem _ h₂
      <;> simp_all
    -- We have shown that x is in the image set
    exact h₁
  
  have h_main : (Set.image (fun i : Fin n => (i.val : ℕ)) Set.univ) = {k | k < n} := by
    apply Set.Subset.antisymm
    · -- Prove the first subset relation
      exact h_subset₁
    · -- Prove the second subset relation
      exact h_subset₂
  
  exact h_main
