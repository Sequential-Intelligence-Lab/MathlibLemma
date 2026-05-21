import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Sum

lemma disjSum_finsetRange_right {α} [DecidableEq α]
    (s : Finset α) (n : ℕ) :
    s.disjSum (Finset.range n)
      = (s.image Sum.inl)
        ∪ ((Finset.range n).image Sum.inr) := by 
  ext x
  simp [Finset.disjSum, Finset.mem_coe, Finset.mem_range, Finset.mem_image, Sum.inl.injEq, Sum.inr.injEq, Multiset.mem_disjSum, Multiset.mem_map, Finset.mem_range, Multiset.mem_range]
  <;> try { 
    split_ifs <;> try { 
      tauto
    } <;> try { 
      omega
    }
  }