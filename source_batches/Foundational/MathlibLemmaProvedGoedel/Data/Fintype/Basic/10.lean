import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.univ_fin_eq_biUnion_singleton (n : ℕ) :
    (Finset.univ : Finset (Fin n)) =
      (Finset.range n).biUnion
        (fun k => ({⟨k, by
          have hk : k < n := by
            sorry
          exact hk
        ⟩} : Finset (Fin n))) := by
  apply Finset.ext
  intro x
  have h_main : x ∈ (Finset.range n).biUnion (fun k => ({⟨k, by
    have hk : k < n := by
      sorry
    exact hk
  ⟩} : Finset (Fin n))) := by
    have h₁ : x.val < n := x.is_lt
    have h₂ : x.val ∈ Finset.range n := Finset.mem_range.mpr h₁
    -- We need to show that x is in the biUnion. We can use x.val as the k.
    have h₃ : x ∈ ({⟨x.val, by
      -- Prove that x.val < n to construct the Finset element
      have hk : x.val < n := x.is_lt
      exact hk
    ⟩} : Finset (Fin n)) := by
      -- Show that x is equal to ⟨x.val, _⟩
      apply Finset.mem_singleton.mpr
      -- Since x : Fin n, we have x = ⟨x.val, x.is_lt⟩
      -- We need to show that ⟨x.val, x.is_lt⟩ = ⟨x.val, _⟩
      -- This is true because the proofs are irrelevant
      cases x with
      | mk val property =>
        simp [Fin.ext_iff]
        <;> aesop
    -- Use the fact that x.val is in Finset.range n to show x is in the biUnion
    have h₄ : x ∈ (Finset.range n).biUnion (fun k => ({⟨k, by
      have hk : k < n := by
        sorry
      exact hk
    ⟩} : Finset (Fin n))) := by
      -- Use the biUnion membership to show x is in the biUnion
      apply Finset.mem_biUnion.mpr
      refine' ⟨x.val, h₂, _⟩
      -- Show that x is in the set {⟨x.val, _⟩}
      exact h₃
    exact h₄
  simp_all [Finset.mem_univ]
  <;> aesop