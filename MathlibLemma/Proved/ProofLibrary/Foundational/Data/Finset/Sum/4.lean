import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma disjSum_union_left {α β} [DecidableEq α] [DecidableEq β]
    [DecidableEq (α ⊕ β)]
    (s₁ s₂ : Finset α) (t : Finset β) :
    (s₁ ∪ s₂).disjSum t = (s₁.disjSum t) ∪ (s₂.disjSum t) := by
  have h_main : (s₁ ∪ s₂).disjSum t = (s₁.disjSum t) ∪ (s₂.disjSum t) := by
    apply Finset.ext
    intro x
    simp only [Finset.mem_union, Finset.mem_disjSum]
    <;>
    (try cases x <;> simp (config := { contextual := true }) [Finset.mem_image, Finset.mem_union]) <;>
    (try tauto) <;>
    (try {
      by_cases h : a ∈ s₁ <;> by_cases h' : a ∈ s₂ <;> simp_all [h, h']
      <;> tauto
    }) <;>
    (try {
      by_cases h : b ∈ t <;> simp_all [h]
      <;> tauto
    })
  apply h_main
