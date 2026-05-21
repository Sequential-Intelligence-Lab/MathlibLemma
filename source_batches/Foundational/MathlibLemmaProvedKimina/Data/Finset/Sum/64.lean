import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma disjSum_image_sumComm {α β} (s : Finset α) (t : Finset β) :
    (s.disjSum t).map (Equiv.sumComm _ _).toEmbedding =
      t.disjSum s := by
  simp [Finset.disjSum, Equiv.sumComm, Finset.map_union, Finset.union_comm]
  <;> try { aesop }
  <;> try { native_decide }