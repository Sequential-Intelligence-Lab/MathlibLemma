import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Filter.tendsto_atTop_principal_iff_subset {α β} [Preorder α] [IsDirected α (· ≤ ·)]
    {f : α → β} {s : Set β} :
    Filter.Tendsto f Filter.atTop (Filter.principal s) ↔
      ∀ᶠ a in Filter.atTop, f a ∈ s := by
  apply Iff.intro
  · -- Assume Tendsto f atTop (principal s), prove ∀ᶠ a in atTop, f a ∈ s
    intro h
    have h1 : f ⁻¹' s ∈ Filter.atTop := by
      apply h
      simp
    simpa using h1
  · -- Assume ∀ᶠ a in atTop, f a ∈ s, prove Tendsto f atTop (principal s)
    intro h
    intro t ht
    have h2 : s ⊆ t := by
      simpa using ht
    have h3 : f ⁻¹' s ∈ Filter.atTop := by
      simpa using h
    have h4 : f ⁻¹' s ⊆ f ⁻¹' t := by
      intro x hx
      have hfx : f x ∈ s := by
        simpa using hx
      have h5 : f x ∈ t := by
        apply h2
        exact hfx
      simpa using h5
    have h6 : f ⁻¹' t ∈ Filter.atTop := by
      apply Filter.mem_of_superset h3
      exact h4
    exact h6