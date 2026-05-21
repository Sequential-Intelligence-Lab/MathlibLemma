import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.subset_of_ssubset_or_eq {α} {s t : Finset α}
    (h : s ⊂ t ∨ s = t) : s ⊆ t := by
  have h_main : s ⊆ t := by
    cases h with
    | inl h_ssubset =>
      -- Case: s ⊂ t
      -- Since s ⊂ t, by definition we have s ⊆ t
      exact h_ssubset.1
    | inr h_eq =>
      -- Case: s = t
      -- Substitute t with s and use the reflexivity of subset
      rw [h_eq]
      <;> exact Finset.Subset.refl _
  exact h_main