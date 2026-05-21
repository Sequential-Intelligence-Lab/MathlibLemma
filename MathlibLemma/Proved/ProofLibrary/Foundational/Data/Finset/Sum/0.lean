import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Finset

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
  ext x
  simp [Finset.disjSum, Finset.mem_insert, Finset.mem_map, Finset.mem_singleton]
  <;> aesop
