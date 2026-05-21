import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma disjSum_filter_left {α β} (p : α → Prop) [DecidablePred p]
    (s : Finset α) (t : Finset β)
    [DecidablePred (fun t : Sum α β => Sum.rec p (fun _ => True) t)] :
    (s.filter p).disjSum t = (s.disjSum t).filter (Sum.rec p (fun _ => True)) := by
  have h_main : (s.filter p).disjSum t = (s.disjSum t).filter (Sum.rec p (fun _ => True)) := by
    apply Finset.ext
    intro x
    simp only [Finset.mem_filter, Finset.mem_disjSum, Sum.rec]
    -- We need to show that x is in the LHS iff x is in the RHS.
    -- Consider the two cases for x: Inl a and Inr b.
    cases x with
    | inl a =>
      -- Case x = Inl a
      simp [Finset.mem_filter]
      <;>
      (try aesop) <;>
      (try
        {
          constructor <;> intro h <;>
          (try simp_all) <;>
          (try aesop) <;>
          (try tauto)
        }) <;>
      (try
        {
          simp_all [Finset.mem_filter]
          <;>
          aesop
        })
    | inr b =>
      -- Case x = Inr b
      simp [Finset.mem_filter]
      <;>
      (try aesop) <;>
      (try
        {
          constructor <;> intro h <;>
          (try simp_all) <;>
          (try aesop) <;>
          (try tauto)
        }) <;>
      (try
        {
          simp_all [Finset.mem_filter]
          <;>
          aesop
        })
  
  apply h_main