import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

noncomputable def hittingBtwn {ι Ω β} [ConditionallyCompleteLinearOrder ι] (u : ι → Ω → β) (s : Set β) (n m : ι) : Ω → ι :=
  fun ω => sInf {i ∈ Set.Icc n m | u i ω ∈ s}

lemma hittingBtwn_eq_left_of_subset
    [ConditionallyCompleteLinearOrder ι] {u : ι → Ω → β}
    {s : Set β} {n m : ι} (hnm : n ≤ m)
    (h_all : ∀ ω, u n ω ∈ s) :
    hittingBtwn u s n m = fun _ ↦ n := by
  have h_main : ∀ (ω : Ω), hittingBtwn u s n m ω = n := by
    intro ω
    have h₁ : n ∈ Set.Icc n m := by
      exact ⟨le_rfl, hnm⟩
    have h₂ : u n ω ∈ s := h_all ω
    have h₃ : n ∈ {i ∈ Set.Icc n m | u i ω ∈ s} := by
      exact ⟨h₁, h₂⟩
    have h₄ : IsLeast {i ∈ Set.Icc n m | u i ω ∈ s} n := by
      refine' ⟨h₃, _⟩
      rintro i ⟨hi₁, hi₂⟩
      -- We need to show that n ≤ i for any i in the set.
      -- Since i ∈ Set.Icc n m, we have n ≤ i by definition.
      have h₅ : n ≤ i := hi₁.1
      exact h₅
    have h₅ : sInf {i ∈ Set.Icc n m | u i ω ∈ s} = n := by
      apply h₄.csInf_eq
      <;>
      (try simp_all) <;>
      (try
        {
          -- Show that the set is bounded below.
          refine' ⟨n, _⟩
          rintro i ⟨hi₁, hi₂⟩
          exact hi₁.1
        })
      <;>
      (try
        {
          -- Show that the set is non-empty.
          exact ⟨n, h₃⟩
        })
    have h₆ : hittingBtwn u s n m ω = sInf {i ∈ Set.Icc n m | u i ω ∈ s} := rfl
    rw [h₆]
    rw [h₅]
    <;>
    (try simp_all)
  
  have h_final : hittingBtwn u s n m = fun _ ↦ n := by
    funext ω
    rw [h_main ω]
    <;> simp
  
  exact h_final