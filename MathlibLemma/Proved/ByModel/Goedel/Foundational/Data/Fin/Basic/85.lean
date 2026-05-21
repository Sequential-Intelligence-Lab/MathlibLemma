import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.add_left_cancel_iff {n : ℕ} {i j k : Fin n} :
    i + j = i + k ↔ j = k := by
  have h_main : i + j = i + k → j = k := by
    intro h
    have h₁ : (i + j).val = (i + k).val := by rw [h]
    have h₂ : (i.val + j.val) % n = (i.val + k.val) % n := by
      simp [Fin.val_add] at h₁ ⊢
      <;> omega
    -- Case analysis on whether i.val + j.val < n and i.val + k.val < n
    have h₃ : j.val = k.val := by
      by_cases h₄ : i.val + j.val < n
      · -- Case 1: i.val + j.val < n
        by_cases h₅ : i.val + k.val < n
        · -- Subcase 1.1: i.val + k.val < n
          have h₆ : (i.val + j.val) % n = i.val + j.val := by
            rw [Nat.mod_eq_of_lt h₄]
          have h₇ : (i.val + k.val) % n = i.val + k.val := by
            rw [Nat.mod_eq_of_lt h₅]
          have h₈ : i.val + j.val = i.val + k.val := by
            omega
          omega
        · -- Subcase 1.2: i.val + k.val ≥ n
          have h₆ : (i.val + j.val) % n = i.val + j.val := by
            rw [Nat.mod_eq_of_lt h₄]
          have h₇ : (i.val + k.val) % n = (i.val + k.val) - n := by
            have h₇₁ : i.val + k.val ≥ n := by omega
            have h₇₂ : (i.val + k.val) % n = (i.val + k.val) - n := by
              rw [← Nat.mod_add_div (i.val + k.val) n]
              have h₇₃ : (i.val + k.val) / n = 1 := by
                have h₇₄ : n ≤ i.val + k.val := by omega
                have h₇₅ : i.val + k.val < 2 * n := by
                  have h₇₆ : i.val < n := i.is_lt
                  have h₇₇ : k.val < n := k.is_lt
                  omega
                have h₇₈ : (i.val + k.val) / n = 1 := by
                  apply Nat.div_eq_of_lt_le
                  <;> omega
                exact h₇₈
              rw [h₇₃]
              <;> simp [Nat.add_assoc]
              <;> ring_nf at *
              <;> omega
            exact h₇₂
          have h₈ : i.val + j.val = (i.val + k.val) - n := by
            omega
          have h₉ : j.val + n = k.val := by
            have h₉₁ : i.val + j.val + n = i.val + k.val := by
              omega
            omega
          have h₁₀ : k.val < n := k.is_lt
          omega
      · -- Case 2: i.val + j.val ≥ n
        by_cases h₅ : i.val + k.val < n
        · -- Subcase 2.1: i.val + k.val < n
          have h₆ : (i.val + j.val) % n = (i.val + j.val) - n := by
            have h₆₁ : i.val + j.val ≥ n := by omega
            have h₆₂ : (i.val + j.val) % n = (i.val + j.val) - n := by
              rw [← Nat.mod_add_div (i.val + j.val) n]
              have h₆₃ : (i.val + j.val) / n = 1 := by
                have h₆₄ : n ≤ i.val + j.val := by omega
                have h₆₅ : i.val + j.val < 2 * n := by
                  have h₆₆ : i.val < n := i.is_lt
                  have h₆₇ : j.val < n := j.is_lt
                  omega
                have h₆₈ : (i.val + j.val) / n = 1 := by
                  apply Nat.div_eq_of_lt_le
                  <;> omega
                exact h₆₈
              rw [h₆₃]
              <;> simp [Nat.add_assoc]
              <;> ring_nf at *
              <;> omega
            exact h₆₂
          have h₇ : (i.val + k.val) % n = i.val + k.val := by
            rw [Nat.mod_eq_of_lt h₅]
          have h₈ : (i.val + j.val) - n = i.val + k.val := by
            omega
          have h₉ : j.val = k.val + n := by
            have h₉₁ : i.val + j.val = i.val + k.val + n := by
              omega
            omega
          have h₁₀ : j.val < n := j.is_lt
          omega
        · -- Subcase 2.2: i.val + k.val ≥ n
          have h₆ : (i.val + j.val) % n = (i.val + j.val) - n := by
            have h₆₁ : i.val + j.val ≥ n := by omega
            have h₆₂ : (i.val + j.val) % n = (i.val + j.val) - n := by
              rw [← Nat.mod_add_div (i.val + j.val) n]
              have h₆₃ : (i.val + j.val) / n = 1 := by
                have h₆₄ : n ≤ i.val + j.val := by omega
                have h₆₅ : i.val + j.val < 2 * n := by
                  have h₆₆ : i.val < n := i.is_lt
                  have h₆₇ : j.val < n := j.is_lt
                  omega
                have h₆₈ : (i.val + j.val) / n = 1 := by
                  apply Nat.div_eq_of_lt_le
                  <;> omega
                exact h₆₈
              rw [h₆₃]
              <;> simp [Nat.add_assoc]
              <;> ring_nf at *
              <;> omega
            exact h₆₂
          have h₇ : (i.val + k.val) % n = (i.val + k.val) - n := by
            have h₇₁ : i.val + k.val ≥ n := by omega
            have h₇₂ : (i.val + k.val) % n = (i.val + k.val) - n := by
              rw [← Nat.mod_add_div (i.val + k.val) n]
              have h₇₃ : (i.val + k.val) / n = 1 := by
                have h₇₄ : n ≤ i.val + k.val := by omega
                have h₇₅ : i.val + k.val < 2 * n := by
                  have h₇₆ : i.val < n := i.is_lt
                  have h₇₇ : k.val < n := k.is_lt
                  omega
                have h₇₈ : (i.val + k.val) / n = 1 := by
                  apply Nat.div_eq_of_lt_le
                  <;> omega
                exact h₇₈
              rw [h₇₃]
              <;> simp [Nat.add_assoc]
              <;> ring_nf at *
              <;> omega
            exact h₇₂
          have h₈ : (i.val + j.val) - n = (i.val + k.val) - n := by
            omega
          omega
    apply Fin.ext
    <;> simp_all
  
  have h_converse : j = k → i + j = i + k := by
    intro h
    rw [h]
  
  have h_final : i + j = i + k ↔ j = k := by
    constructor
    · -- Prove the forward direction: i + j = i + k → j = k
      intro h
      exact h_main h
    · -- Prove the reverse direction: j = k → i + j = i + k
      intro h
      exact h_converse h
  
  exact h_final