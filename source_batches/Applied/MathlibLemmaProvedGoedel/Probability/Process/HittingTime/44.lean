import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

def hittingBtwn {ι : Type*} [ConditionallyCompleteLinearOrder ι] {Ω : Type*} {α : Type*} (f : ι → Ω → α) (s : Set α) (n m : ι) : Set ι :=
  {i : ι | n ≤ i ∧ i ≤ m ∧ ∃ ω, f i ω ∈ s}

lemma hittingBtwn_prod_snd
    [ConditionallyCompleteLinearOrder ι]
    {u : ι → Ω → β} {v : ι → Ω → γ} {t : Set γ} {n m : ι} :
    hittingBtwn (fun i ω => (u i ω, v i ω)) (Set.univ ×ˢ t) n m
      = hittingBtwn v t n m := by
  have h_main : hittingBtwn (fun i ω => (u i ω, v i ω)) (Set.univ ×ˢ t) n m = hittingBtwn v t n m := by
    apply Set.ext
    intro i
    simp only [hittingBtwn, Set.mem_setOf_eq]
    constructor
    · -- Prove the forward direction: if i is in the LHS, then it is in the RHS
      intro h
      have h₁ : n ≤ i := h.1
      have h₂ : i ≤ m := h.2.1
      have h₃ : ∃ (ω : Ω), (u i ω, v i ω) ∈ Set.univ ×ˢ t := h.2.2
      refine' ⟨h₁, h₂, _⟩
      -- Extract the witness ω and simplify the membership condition
      obtain ⟨ω, hω⟩ := h₃
      have h₄ : v i ω ∈ t := by
        simp [Set.mem_prod] at hω
        tauto
      exact ⟨ω, h₄⟩
    · -- Prove the reverse direction: if i is in the RHS, then it is in the LHS
      intro h
      have h₁ : n ≤ i := h.1
      have h₂ : i ≤ m := h.2.1
      have h₃ : ∃ (ω : Ω), v i ω ∈ t := h.2.2
      refine' ⟨h₁, h₂, _⟩
      -- Extract the witness ω and construct the pair
      obtain ⟨ω, hω⟩ := h₃
      refine' ⟨ω, _⟩
      simp [Set.mem_prod, Set.mem_univ, true_and]
      <;> aesop
  exact h_main