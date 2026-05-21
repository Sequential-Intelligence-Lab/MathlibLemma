import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma MulAction.orbit_eq_singleton_iff [Monoid M] [MulAction M α] {a : α} :
    MulAction.orbit M a = {a} ↔ a ∈ MulAction.fixedPoints M α := by
  have h_imp : MulAction.orbit M a = {a} → a ∈ MulAction.fixedPoints M α := by
    intro h
    have h₁ : ∀ (m : M), m • a = a := by
      intro m
      have h₂ : m • a ∈ MulAction.orbit M a := by
        -- Prove that m • a is in the orbit of a
        refine' ⟨m, _⟩
        <;> simp [mul_one]
      -- Since the orbit is {a}, m • a must be a
      rw [h] at h₂
      simp only [Set.mem_singleton_iff] at h₂
      exact h₂
    -- Use the fact that m • a = a for all m to conclude a is a fixed point
    exact h₁
  
  have h_converse : a ∈ MulAction.fixedPoints M α → MulAction.orbit M a = {a} := by
    intro h
    apply Set.Subset.antisymm
    · -- Prove that the orbit is a subset of {a}
      intro x hx
      rcases hx with ⟨m, rfl⟩
      have h₁ : m • a = a := by
        have h₂ : ∀ (m : M), m • a = a := by
          intro m
          exact h m
        exact h₂ m
      simp [h₁]
    · -- Prove that {a} is a subset of the orbit
      intro x hx
      simp only [Set.mem_singleton_iff] at hx
      rw [hx]
      -- Show that a is in the orbit of a
      refine' ⟨1, _⟩
      simp [one_smul]
  
  have h_main : MulAction.orbit M a = {a} ↔ a ∈ MulAction.fixedPoints M α := by
    constructor
    · -- Prove the forward direction: if the orbit is {a}, then a is a fixed point
      intro h
      exact h_imp h
    · -- Prove the backward direction: if a is a fixed point, then the orbit is {a}
      intro h
      exact h_converse h
  
  exact h_main