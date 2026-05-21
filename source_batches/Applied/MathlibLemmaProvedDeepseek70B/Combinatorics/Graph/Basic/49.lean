import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Graph.mem_incidenceSet_iff {G : Graph α β} {x : α} {e : β} :
    e ∈ G.incidenceSet x ↔ G.Inc e x := by
  -- Construct the proof by proving both directions of the biconditional statement.
  constructor <;> simp_all [Graph.mem_incidenceSet]
  -- The first direction: if e is in the incidence set of x, then e is incident to x.
  -- This follows directly from the definition of the incidence set.
  <;> aesop
  -- The second direction: if e is incident to x, then e is in the incidence set of x.
  -- This also follows directly from the definition of the incidence set.
  <;> aesop