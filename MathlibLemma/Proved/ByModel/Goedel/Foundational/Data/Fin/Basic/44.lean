import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.subsingleton_iff_zero_or_one {n : ℕ} :
    (Subsingleton (Fin n)) ↔ n = 0 ∨ n = 1 := by
  have h_main : (Subsingleton (Fin n)) ↔ n = 0 ∨ n = 1 := by
    constructor
    · -- Prove the forward direction: if Fin n is a subsingleton, then n = 0 or n = 1
      intro h_sub
      by_cases hn : n = 0
      · -- Case n = 0
        exact Or.inl hn
      · -- Case n ≠ 0
        have h₁ : n ≠ 0 := hn
        have h₂ : n ≥ 1 := by
          by_contra h
          have h₃ : n = 0 := by
            omega
          contradiction
        -- Now we know n ≥ 1, we need to check if n = 1 or n ≥ 2
        by_cases hn₁ : n = 1
        · -- Subcase n = 1
          exact Or.inr hn₁
        · -- Subcase n ≠ 1, so n ≥ 2
          have h₃ : n ≥ 2 := by
            by_contra h
            have h₄ : n < 2 := by linarith
            have h₅ : n = 1 := by
              omega
            contradiction
          -- Now we have n ≥ 2, we can find two distinct elements in Fin n
          have h₄ : ¬Subsingleton (Fin n) := by
            -- Construct two distinct elements in Fin n
            have h₅ : 0 < n := by linarith
            have h₆ : 1 < n := by linarith
            let a : Fin n := ⟨0, by omega⟩
            let b : Fin n := ⟨1, by omega⟩
            have h₇ : a ≠ b := by
              intro h_eq
              simp [a, b, Fin.ext_iff] at h_eq
              <;> omega
            -- Since a ≠ b, Fin n is not a subsingleton
            intro h_subsingleton
            have h₈ : a = b := h_subsingleton.elim a b
            contradiction
          -- Contradiction arises because we assumed Fin n is a subsingleton
          exact absurd h_sub h₄
    · -- Prove the backward direction: if n = 0 or n = 1, then Fin n is a subsingleton
      intro h
      cases h with
      | inl h₀ =>
        -- Case n = 0
        subst h₀
        -- Fin 0 is empty, so it's trivially a subsingleton
        exact inferInstance
      | inr h₀ =>
        -- Case n = 1
        subst h₀
        -- Fin 1 has only one element, so it's a subsingleton
        exact ⟨fun a b => by
          fin_cases a <;> fin_cases b <;> rfl⟩
  exact h_main