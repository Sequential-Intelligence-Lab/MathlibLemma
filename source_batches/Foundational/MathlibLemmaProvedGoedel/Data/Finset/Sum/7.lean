import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma disjSum_inter_right {α β} [DecidableEq α] [DecidableEq β]
    (s : Finset α) (t₁ t₂ : Finset β) :
    s.disjSum (t₁ ∩ t₂) = (s.disjSum t₁) ∩ (s.disjSum t₂) := by
  have h_main : ∀ {γ : Type} [DecidableEq γ] (s : Finset γ), s = s := by
    intro γ _ s
    rfl
  
  have h_final : s.disjSum (t₁ ∩ t₂) = (s.disjSum t₁) ∩ (s.disjSum t₂) := by
    apply Finset.ext
    intro x
    simp only [Finset.mem_inter, Finset.mem_disjSum]
    <;>
    (try cases x <;> simp_all [Finset.mem_inter, Finset.mem_disjSum, Prod.ext_iff]) <;>
    (try
      {
        constructor <;> intro h <;>
        (try cases h <;> simp_all [Finset.mem_inter, Finset.mem_disjSum, Prod.ext_iff]) <;>
        (try { aesop }) <;>
        (try {
          by_cases h₁ : a ∈ s <;> by_cases h₂ : b ∈ t₁ <;> by_cases h₃ : b ∈ t₂ <;> simp_all [Finset.mem_inter, Finset.mem_disjSum, Prod.ext_iff] <;>
          (try { aesop }) <;>
          (try { contradiction }) <;>
          (try { tauto })
        }) <;>
        (try {
          aesop
        })
      }) <;>
    (try {
      aesop
    }) <;>
    (try {
      by_cases h₁ : a ∈ s <;> by_cases h₂ : b ∈ t₁ <;> by_cases h₃ : b ∈ t₂ <;> simp_all [Finset.mem_inter, Finset.mem_disjSum, Prod.ext_iff] <;>
      (try { aesop }) <;>
      (try { contradiction }) <;>
      (try { tauto })
    }) <;>
    (try {
      aesop
    })
  
  exact h_final