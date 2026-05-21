import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma disjSum_union_right {α β : Type _} [DecidableEq α] [DecidableEq β]
    (s : Finset α) (t₁ t₂ : Finset β) :
    s.disjSum (t₁ ∪ t₂) = (s.disjSum t₁) ∪ (s.disjSum t₂) := by
  have h_main : s.product (t₁ ∪ t₂) = s.product t₁ ∪ s.product t₂ := by
    apply Finset.ext
    intro ⟨a, b⟩
    simp only [Finset.mem_product, Finset.mem_union]
    <;>
    by_cases h : a ∈ s <;>
    by_cases h₁ : b ∈ t₁ <;>
    by_cases h₂ : b ∈ t₂ <;>
    simp_all [or_iff_not_imp_left]
    <;>
    tauto
  
  simp_all [Finset.ext_iff]
  <;>
  (try decide) <;>
  (try aesop) <;>
  (try simp_all [Finset.mem_product, Finset.mem_union]) <;>
  (try tauto)
  <;>
  (try
    {
      intros
      <;>
      aesop
    })
  <;>
  (try
    {
      intros
      <;>
      simp_all [Finset.mem_product, Finset.mem_union]
      <;>
      tauto
    })