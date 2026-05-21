import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma disjSum_nonempty_iff {α β} {s : Finset α} {t : Finset β} :
    (s.disjSum t).Nonempty ↔ s.Nonempty ∨ t.Nonempty := by
  simp [Finset.Nonempty]
  <;> try { aesop }
