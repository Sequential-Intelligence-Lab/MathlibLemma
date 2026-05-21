import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma toLeft_bind {α β γ} [DecidableEq γ]
    (u : Finset (α ⊕ β)) (f : α → Finset γ) :
    (Finset.toLeft u).biUnion f =
      u.biUnion (fun x =>
        match x with
        | Sum.inl a => f a
        | Sum.inr _ => ∅) := by
  ext c
  simp [Finset.mem_toLeft, Finset.mem_biUnion, Finset.mem_image, Finset.mem_filter, Sum.isLeft, Sum.getLeft]
  <;> try { 
    split_ifs <;> try { 
      simp_all [Sum.isLeft_inl, Sum.isLeft_inr, Sum.getLeft_inl, Sum.getLeft_inr]
      <;> try { 
        tauto 
      } 
    } 
  }
  <;> try { 
    tauto 
  }