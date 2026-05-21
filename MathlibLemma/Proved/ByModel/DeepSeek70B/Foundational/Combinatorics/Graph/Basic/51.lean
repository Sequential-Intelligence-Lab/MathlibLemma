import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Graph.incidenceSet_mono_of_vertexSubset {G : Graph α β}
    {x y : α} (hxy : x = y) :
    G.incidenceSet x ⊆ G.incidenceSet y := by
  -- Given that x = y, we substitute y for x in the expression for the incidence set of x.
  rw [hxy]
  -- Since x and y are the same, the incidence set of x is the same as the incidence set of y.
  -- This directly implies that the incidence set of x is a subset of the incidence set of y.
  <;> rfl