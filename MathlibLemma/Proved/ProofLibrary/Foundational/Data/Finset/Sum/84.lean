import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma disjSum_finsetRange_right {α} [DecidableEq α]
    (s : Finset α) (n : ℕ) :
    s.disjSum (Finset.range n)
      = (s.image Sum.inl)
        ∪ ((Finset.range n).image Sum.inr) := by
  have h_main : s.disjSum (Finset.range n) = (s.image Sum.inl) ∪ ((Finset.range n).image Sum.inr) := by
    rw [Finset.disjSum]
    <;> simp [Finset.ext_iff]
    <;> aesop
  
  apply h_main
