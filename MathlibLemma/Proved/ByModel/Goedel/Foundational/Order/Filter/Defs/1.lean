import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Filter.mem_of_eq_univ {α} (f : Filter α) {s : Set α} (hs : s ∈ f) (hsu : s = Set.univ) :
    Set.univ ∈ f := by
  have h_subset : s ⊆ Set.univ := by
    rw [hsu]
    <;> simp [Set.subset_univ]
  
  have h_main : Set.univ ∈ f := by
    have h₁ : s ⊆ Set.univ := h_subset
    -- Use the property of filters that if a set is in the filter and it is a subset of another set, then the other set is also in the filter.
    have h₂ : Set.univ ∈ f := f.mem_of_superset hs h₁
    exact h₂
  
  exact h_main