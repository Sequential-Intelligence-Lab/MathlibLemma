import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.add_right_cancel {n : ℕ} {i j k : Fin n} (h : i + k = j + k) : i = j := by
  have h₁ : (i.val + k.val) % n = (j.val + k.val) % n := by
    have h₂ : (i + k).val = (j + k).val := by
      rw [h]
    have h₃ : (i + k).val = (i.val + k.val) % n := by
      simp [Fin.val_add]
    have h₄ : (j + k).val = (j.val + k.val) % n := by
      simp [Fin.val_add]
    rw [h₃] at h₂
    rw [h₄] at h₂
    exact h₂
  
  have h₂ : i.val = j.val := by
    have h₃ : i.val < n := i.is_lt
    have h₄ : j.val < n := j.is_lt
    have h₅ : k.val < n := k.is_lt
    -- Case analysis based on whether i.val + k.val < n and j.val + k.val < n
    by_cases h₆ : i.val + k.val < n
    · -- Case 1: i.val + k.val < n
      by_cases h₇ : j.val + k.val < n
      · -- Subcase 1.1: j.val + k.val < n
        have h₈ : (i.val + k.val) % n = i.val + k.val := Nat.mod_eq_of_lt h₆
        have h₉ : (j.val + k.val) % n = j.val + k.val := Nat.mod_eq_of_lt h₇
        have h₁₀ : i.val + k.val = j.val + k.val := by
          rw [h₈] at h₁
          rw [h₉] at h₁
          omega
        have h₁₁ : i.val = j.val := by
          omega
        exact h₁₁
      · -- Subcase 1.2: j.val + k.val ≥ n
        have h₈ : (i.val + k.val) % n = i.val + k.val := Nat.mod_eq_of_lt h₆
        have h₉ : (j.val + k.val) % n = (j.val + k.val) - n := by
          have h₁₀ : j.val + k.val ≥ n := by omega
          have h₁₁ : (j.val + k.val) % n = (j.val + k.val) - n := by
            have h₁₂ : (j.val + k.val) % n = (j.val + k.val) - n := by
              rw [← Nat.mod_add_div (j.val + k.val) n]
              have h₁₃ : (j.val + k.val) / n = 1 := by
                have h₁₄ : n ≤ j.val + k.val := by omega
                have h₁₅ : j.val + k.val < 2 * n := by
                  have h₁₆ : j.val < n := j.is_lt
                  have h₁₇ : k.val < n := k.is_lt
                  omega
                have h₁₈ : (j.val + k.val) / n = 1 := by
                  apply Nat.div_eq_of_lt_le
                  <;> omega
                exact h₁₈
              rw [h₁₃]
              <;> simp [Nat.mul_mod, Nat.add_mod, Nat.mod_mod]
              <;> omega
            exact h₁₂
          exact h₁₁
        have h₁₀ : i.val + k.val = (j.val + k.val) - n := by
          rw [h₈] at h₁
          rw [h₉] at h₁
          omega
        have h₁₁ : i.val + n = j.val := by
          have h₁₂ : j.val + k.val ≥ n := by omega
          have h₁₃ : (j.val + k.val) - n + n = j.val + k.val := by
            have h₁₄ : n ≤ j.val + k.val := by omega
            have h₁₅ : (j.val + k.val) - n + n = j.val + k.val := by
              rw [Nat.sub_add_cancel h₁₄]
            exact h₁₅
          omega
        have h₁₂ : i.val + n ≤ j.val := by
          omega
        have h₁₃ : j.val < n := j.is_lt
        have h₁₄ : i.val + n ≥ n := by
          omega
        omega
    · -- Case 2: i.val + k.val ≥ n
      have h₇ : i.val + k.val ≥ n := by omega
      by_cases h₈ : j.val + k.val < n
      · -- Subcase 2.1: j.val + k.val < n
        have h₉ : (i.val + k.val) % n = (i.val + k.val) - n := by
          have h₁₀ : (i.val + k.val) % n = (i.val + k.val) - n := by
            have h₁₁ : (i.val + k.val) % n = (i.val + k.val) - n := by
              rw [← Nat.mod_add_div (i.val + k.val) n]
              have h₁₂ : (i.val + k.val) / n = 1 := by
                have h₁₃ : n ≤ i.val + k.val := by omega
                have h₁₄ : i.val + k.val < 2 * n := by
                  have h₁₅ : i.val < n := i.is_lt
                  have h₁₆ : k.val < n := k.is_lt
                  omega
                have h₁₇ : (i.val + k.val) / n = 1 := by
                  apply Nat.div_eq_of_lt_le
                  <;> omega
                exact h₁₇
              rw [h₁₂]
              <;> simp [Nat.mul_mod, Nat.add_mod, Nat.mod_mod]
              <;> omega
            exact h₁₁
          exact h₁₀
        have h₁₀ : (j.val + k.val) % n = j.val + k.val := Nat.mod_eq_of_lt h₈
        have h₁₁ : (i.val + k.val) - n = j.val + k.val := by
          rw [h₉] at h₁
          rw [h₁₀] at h₁
          omega
        have h₁₂ : i.val = j.val + n := by
          have h₁₃ : i.val + k.val ≥ n := by omega
          have h₁₄ : (i.val + k.val) - n + n = i.val + k.val := by
            have h₁₅ : n ≤ i.val + k.val := by omega
            have h₁₆ : (i.val + k.val) - n + n = i.val + k.val := by
              rw [Nat.sub_add_cancel h₁₅]
            exact h₁₆
          omega
        have h₁₃ : i.val < n := i.is_lt
        have h₁₄ : j.val + n ≥ n := by
          omega
        omega
      · -- Subcase 2.2: j.val + k.val ≥ n
        have h₉ : (i.val + k.val) % n = (i.val + k.val) - n := by
          have h₁₀ : (i.val + k.val) % n = (i.val + k.val) - n := by
            have h₁₁ : (i.val + k.val) % n = (i.val + k.val) - n := by
              rw [← Nat.mod_add_div (i.val + k.val) n]
              have h₁₂ : (i.val + k.val) / n = 1 := by
                have h₁₃ : n ≤ i.val + k.val := by omega
                have h₁₄ : i.val + k.val < 2 * n := by
                  have h₁₅ : i.val < n := i.is_lt
                  have h₁₆ : k.val < n := k.is_lt
                  omega
                have h₁₇ : (i.val + k.val) / n = 1 := by
                  apply Nat.div_eq_of_lt_le
                  <;> omega
                exact h₁₇
              rw [h₁₂]
              <;> simp [Nat.mul_mod, Nat.add_mod, Nat.mod_mod]
              <;> omega
            exact h₁₁
          exact h₁₀
        have h₁₀ : (j.val + k.val) % n = (j.val + k.val) - n := by
          have h₁₁ : (j.val + k.val) % n = (j.val + k.val) - n := by
            have h₁₂ : (j.val + k.val) % n = (j.val + k.val) - n := by
              rw [← Nat.mod_add_div (j.val + k.val) n]
              have h₁₃ : (j.val + k.val) / n = 1 := by
                have h₁₄ : n ≤ j.val + k.val := by omega
                have h₁₅ : j.val + k.val < 2 * n := by
                  have h₁₆ : j.val < n := j.is_lt
                  have h₁₇ : k.val < n := k.is_lt
                  omega
                have h₁₈ : (j.val + k.val) / n = 1 := by
                  apply Nat.div_eq_of_lt_le
                  <;> omega
                exact h₁₈
              rw [h₁₃]
              <;> simp [Nat.mul_mod, Nat.add_mod, Nat.mod_mod]
              <;> omega
            exact h₁₂
          exact h₁₁
        have h₁₁ : (i.val + k.val) - n = (j.val + k.val) - n := by
          rw [h₉] at h₁
          rw [h₁₀] at h₁
          omega
        have h₁₂ : i.val + k.val = j.val + k.val := by
          omega
        have h₁₃ : i.val = j.val := by
          omega
        exact h₁₃
  
  have h₃ : i = j := by
    apply Fin.ext
    <;> simp_all
  
  exact h₃
