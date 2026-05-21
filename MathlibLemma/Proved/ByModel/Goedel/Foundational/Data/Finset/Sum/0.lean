import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma disjSum_singleton_left {α β} [DecidableEq α] [DecidableEq β]
    (a : α) (t : Finset β) :
    ({a} : Finset α).disjSum t =
      insert (Sum.inl a : Sum α β)
        (t.map
          ⟨Sum.inr,
            by
              intro x y h
              cases h
              rfl⟩) := by
  have h_main : ({a} : Finset α).disjSum t = insert (Sum.inl a : Sum α β) (t.map ⟨Sum.inr, by intro x y h; cases h <;> rfl⟩) := by
    apply Finset.ext
    intro x
    simp only [Finset.mem_disjSum, Finset.mem_insert, Finset.mem_singleton, Finset.mem_map]
    <;>
    constructor <;>
    intro h <;>
    (try cases h with
    | inl h =>
      -- Case: x = Sum.inl a
      simp_all [Sum.inl_inj]
      <;>
      aesop
    | inr h =>
      -- Case: x = Sum.inr b for some b ∈ t
      simp_all [Sum.inr_inj]
      <;>
      aesop) <;>
    (try {
      -- Case: x = Sum.inl a or x = Sum.inr b for some b ∈ t
      cases x with
      | inl x =>
        -- Subcase: x = Sum.inl y
        by_cases h₁ : x = a
        · -- Subsubcase: y = a
          simp_all [Sum.inl_inj]
          <;>
          aesop
        · -- Subsubcase: y ≠ a
          simp_all [Sum.inl_inj]
          <;>
          aesop
      | inr x =>
        -- Subcase: x = Sum.inr y
        simp_all [Sum.inr_inj]
        <;>
        aesop
    }) <;>
    (try {
      -- Use Aesop to handle the remaining cases
      aesop
    })
  
  rw [h_main]
  <;>
  simp_all [Function.Embedding.coeFn_mk]
  <;>
  aesop