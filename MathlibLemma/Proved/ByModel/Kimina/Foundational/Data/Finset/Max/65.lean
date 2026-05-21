import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Finset.exists_mem_eq_max' {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty) :
    ∃ a ∈ s, a = s.max' hs := by
  refine ⟨s.max' hs, ?_, rfl⟩
  apply Finset.max'_mem
  all_goals try exact hs