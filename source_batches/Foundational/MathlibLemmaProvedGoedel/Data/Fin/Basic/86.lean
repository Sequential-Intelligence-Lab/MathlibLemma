import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.add_right_cancel_iff {n : ℕ} {i j k : Fin n} :
    i + k = j + k ↔ i = j := by
  have h_backward : i = j → i + k = j + k := by
    intro h
    rw [h]
    <;> simp [add_assoc]
    <;> rfl
  
  have h_forward : i + k = j + k → i = j := by
    intro h
    have h₁ : (i : ℕ) < n := i.is_lt
    have h₂ : (j : ℕ) < n := j.is_lt
    have h₃ : (k : ℕ) < n := k.is_lt
    have h₄ : (i + k : Fin n) = (j + k : Fin n) := h
    have h₅ : (i + k : Fin n).val = (j + k : Fin n).val := by rw [h₄]
    have h₆ : ((i : ℕ) + (k : ℕ)) % n = ((j : ℕ) + (k : ℕ)) % n := by
      simp [Fin.val_add] at h₅ ⊢
      <;> omega
    have h₇ : (i : ℕ) = (j : ℕ) := by
      have h₈ : (i : ℤ) ≡ (j : ℤ) [ZMOD n] := by
        have h₉ : ((i : ℕ) + (k : ℕ)) % n = ((j : ℕ) + (k : ℕ)) % n := h₆
        have h₁₀ : ((i : ℕ) + (k : ℕ) : ℤ) ≡ ((j : ℕ) + (k : ℕ) : ℤ) [ZMOD n] := by
          rw [Int.ModEq]
          norm_cast at h₉ ⊢
          <;> simp_all [Nat.mod_eq_of_lt]
          <;> omega
        have h₁₁ : ((i : ℕ) : ℤ) ≡ ((j : ℕ) : ℤ) [ZMOD n] := by
          have h₁₂ : ((i : ℕ) + (k : ℕ) : ℤ) ≡ ((j : ℕ) + (k : ℕ) : ℤ) [ZMOD n] := h₁₀
          have h₁₃ : ((i : ℕ) : ℤ) ≡ ((j : ℕ) : ℤ) [ZMOD n] := by
            calc
              ((i : ℕ) : ℤ) = ((i : ℕ) + (k : ℕ) : ℤ) - (k : ℤ) := by
                simp [Int.cast_add, Int.cast_ofNat]
                <;> ring_nf
                <;> norm_num
              _ ≡ ((j : ℕ) + (k : ℕ) : ℤ) - (k : ℤ) [ZMOD n] := by
                apply Int.ModEq.sub_right
                exact h₁₂
              _ = ((j : ℕ) : ℤ) := by
                simp [Int.cast_add, Int.cast_ofNat]
                <;> ring_nf
                <;> norm_num
          exact h₁₃
        exact h₁₁
      have h₉ : (i : ℤ) ≡ (j : ℤ) [ZMOD n] := h₈
      have h₁₀ : (i : ℕ) < n := i.is_lt
      have h₁₁ : (j : ℕ) < n := j.is_lt
      have h₁₂ : (i : ℤ) % n = (j : ℤ) % n := by
        rw [Int.ModEq] at h₉
        exact h₉
      have h₁₃ : (i : ℕ) = (j : ℕ) := by
        have h₁₄ : (i : ℕ) % n = (j : ℕ) % n := by
          norm_cast at h₁₂ ⊢
          <;>
          (try omega) <;>
          (try simp_all [Int.emod_eq_emod_iff_emod_sub_eq_zero]) <;>
          (try omega) <;>
          (try
            {
              have h₁₅ : (i : ℕ) < n := i.is_lt
              have h₁₆ : (j : ℕ) < n := j.is_lt
              omega
            })
        have h₁₅ : (i : ℕ) < n := i.is_lt
        have h₁₆ : (j : ℕ) < n := j.is_lt
        have h₁₇ : (i : ℕ) % n = (i : ℕ) := Nat.mod_eq_of_lt h₁₅
        have h₁₈ : (j : ℕ) % n = (j : ℕ) := Nat.mod_eq_of_lt h₁₆
        have h₁₉ : (i : ℕ) = (j : ℕ) := by
          omega
        exact h₁₉
      exact h₁₃
    have h₈ : i = j := by
      apply Fin.ext
      exact h₇
    exact h₈
  
  exact ⟨h_forward, h_backward⟩