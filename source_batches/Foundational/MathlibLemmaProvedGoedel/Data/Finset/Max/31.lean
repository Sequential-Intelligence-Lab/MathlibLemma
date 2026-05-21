import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Finset.min'_union_eq_right_of_subset {α} [LinearOrder α]
    {s t : Finset α} (hs : s.Nonempty) (ht : t.Nonempty) (hsub : s ⊆ t)
    (hmin : t.min' ht ∉ s) :
    (s ∪ t).min' (by
      rcases hs with ⟨x, hx⟩
      exact ⟨x, Finset.mem_union.mpr (Or.inl hx)⟩) = t.min' ht := by
  have h₁ : t.min' ht ∈ s ∪ t := by
    have h₂ : t.min' ht ∈ t := Finset.min'_mem t ht
    have h₃ : t.min' ht ∈ s ∪ t := Finset.mem_union_right s h₂
    exact h₃
  
  have h₂ : ∀ x ∈ s ∪ t, t.min' ht ≤ x := by
    intro x hx
    have h₃ : x ∈ s ∪ t := hx
    have h₄ : x ∈ s ∨ x ∈ t := by simpa using h₃
    cases h₄ with
    | inl h₄ =>
      -- Case: x ∈ s
      have h₅ : x ∈ t := hsub h₄
      have h₆ : t.min' ht ≤ x := Finset.min'_le t x h₅
      exact h₆
    | inr h₄ =>
      -- Case: x ∈ t
      have h₅ : t.min' ht ≤ x := Finset.min'_le t x h₄
      exact h₅
  
  have h₃ : (s ∪ t).min' (by
      rcases hs with ⟨x, hx⟩
      exact ⟨x, Finset.mem_union.mpr (Or.inl hx)⟩) = t.min' ht := by
    have h₄ : (s ∪ t).min' (by
        rcases hs with ⟨x, hx⟩
        exact ⟨x, Finset.mem_union.mpr (Or.inl hx)⟩) = t.min' ht := by
      apply le_antisymm
      · -- Prove that (s ∪ t).min' ≤ t.min'
        have h₅ : (s ∪ t).min' (by
            rcases hs with ⟨x, hx⟩
            exact ⟨x, Finset.mem_union.mpr (Or.inl hx)⟩) ≤ t.min' ht := by
          apply Finset.min'_le
          <;> simp_all [Finset.mem_union]
          <;> aesop
        exact h₅
      · -- Prove that t.min' ≤ (s ∪ t).min'
        have h₅ : t.min' ht ≤ (s ∪ t).min' (by
            rcases hs with ⟨x, hx⟩
            exact ⟨x, Finset.mem_union.mpr (Or.inl hx)⟩) := by
          apply h₂
          apply Finset.min'_mem
        exact h₅
    exact h₄
  
  apply h₃