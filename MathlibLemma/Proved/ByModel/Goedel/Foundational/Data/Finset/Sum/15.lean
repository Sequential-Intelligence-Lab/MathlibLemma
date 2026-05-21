import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma disjSum_filter_right {α β} (q : β → Prop) [DecidablePred q]
    (s : Finset α) (t : Finset β)
    [DecidablePred (fun x : Sum α β => Sum.rec (fun _ => True) q x)] :
    s.disjSum (t.filter q) = (s.disjSum t).filter (Sum.rec (fun _ => True) q) := by
  have h_main : ∀ (x : Sum α β), x ∈ s.disjSum (t.filter q) ↔ x ∈ (s.disjSum t).filter (Sum.rec (fun _ => True) q) := by
    intro x
    constructor
    · -- Prove the forward direction: if x ∈ s.disjSum (t.filter q), then x ∈ (s.disjSum t).filter (Sum.rec (fun _ => True) q)
      intro h
      simp only [Finset.mem_disjSum, Finset.mem_filter] at h ⊢
      -- Consider the cases for x being in the left or right part of the disjunction
      cases x <;> simp_all [Sum.rec, Finset.mem_disjSum]
      <;>
      (try { aesop }) <;>
      (try {
        -- Case: x is in the left part
        left
        <;> aesop
      }) <;>
      (try {
        -- Case: x is in the right part
        right
        <;> aesop
      })
    · -- Prove the backward direction: if x ∈ (s.disjSum t).filter (Sum.rec (fun _ => True) q), then x ∈ s.disjSum (t.filter q)
      intro h
      simp only [Finset.mem_disjSum, Finset.mem_filter] at h ⊢
      -- Consider the cases for x being in the left or right part of the disjunction
      cases x <;> simp_all [Sum.rec, Finset.mem_disjSum]
      <;>
      (try { aesop }) <;>
      (try {
        -- Case: x is in the left part
        left
        <;> aesop
      }) <;>
      (try {
        -- Case: x is in the right part
        right
        <;> aesop
      })
  
  have h_final : s.disjSum (t.filter q) = (s.disjSum t).filter (Sum.rec (fun _ => True) q) := by
    apply Finset.ext
    intro x
    exact h_main x
  
  apply h_final