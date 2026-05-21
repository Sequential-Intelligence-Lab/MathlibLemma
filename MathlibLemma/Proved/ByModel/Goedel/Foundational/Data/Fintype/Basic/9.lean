import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma univ_fin_succ (n : ℕ) :
    (Finset.univ : Finset (Fin (n + 1))) =
      insert 0 ((Finset.univ : Finset (Fin n)).map
        ⟨Fin.succ, Fin.succ_injective (n := n)⟩) := by
  have h_subset₁ : insert 0 ((Finset.univ : Finset (Fin n)).map ⟨Fin.succ, Fin.succ_injective (n := n)⟩) ⊆ Finset.univ := by
    intro x hx
    simp only [Finset.mem_insert, Finset.mem_map, Finset.mem_univ, true_or] at hx ⊢
    <;>
    (try aesop) <;>
    (try simp_all [Fin.ext_iff]) <;>
    (try omega) <;>
    (try aesop)
  
  have h_subset₂ : Finset.univ ⊆ insert 0 ((Finset.univ : Finset (Fin n)).map ⟨Fin.succ, Fin.succ_injective (n := n)⟩) := by
    intro x _
    have h : x = 0 ∨ ∃ (i : Fin n), x = Fin.succ i := by
      by_cases h₀ : x.val = 0
      · -- Case: x.val = 0
        have h₁ : x = 0 := by
          apply Fin.ext
          simp_all [Fin.val_zero]
          <;>
          (try omega)
        exact Or.inl h₁
      · -- Case: x.val ≠ 0
        have h₁ : x.val ≥ 1 := by
          have h₂ : x.val < n + 1 := x.is_lt
          have h₃ : x.val ≠ 0 := h₀
          omega
        have h₂ : x.val - 1 < n := by
          have h₃ : x.val < n + 1 := x.is_lt
          omega
        -- Construct i : Fin n such that x = Fin.succ i
        have h₃ : ∃ (i : Fin n), x = Fin.succ i := by
          use ⟨x.val - 1, h₂⟩
          have h₄ : Fin.succ (⟨x.val - 1, h₂⟩ : Fin n) = x := by
            apply Fin.ext
            simp [Fin.val_succ]
            <;>
            (try omega) <;>
            (try
              {
                have h₅ : x.val ≥ 1 := h₁
                omega
              })
          rw [h₄]
        exact Or.inr h₃
    -- Now we need to show that x is in the insert 0 (map ...)
    cases h with
    | inl h =>
      -- Case: x = 0
      simp [h]
    | inr h =>
      -- Case: x = Fin.succ i for some i : Fin n
      obtain ⟨i, hi⟩ := h
      simp_all [Finset.mem_insert, Finset.mem_map]
      <;>
      (try aesop)
      <;>
      (try
        {
          use i
          <;> simp_all [Fin.ext_iff]
          <;>
          (try omega)
        })
  
  have h_main : (Finset.univ : Finset (Fin (n + 1))) = insert 0 ((Finset.univ : Finset (Fin n)).map ⟨Fin.succ, Fin.succ_injective (n := n)⟩) := by
    apply Finset.Subset.antisymm
    · exact h_subset₂
    · exact h_subset₁
  
  exact h_main