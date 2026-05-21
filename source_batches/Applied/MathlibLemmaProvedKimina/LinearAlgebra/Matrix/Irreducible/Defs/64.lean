import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


/-- For a quiver on `n`, the set of indices reachable from a fixed index is closed under
composition of paths. (Stub version: not proved.) -/
lemma Matrix.toQuiver_reachable_closed
    {n R : Type*} [Ring R] [LinearOrder R]
    (A : Matrix n n R) (i : n) [Quiver n] :
    ∀ j k,
      Nonempty (Quiver.Path i j) →
      Nonempty (Quiver.Path j k) →
      Nonempty (Quiver.Path i k) := by
  intro j k hij hjk
  have h1 : Nonempty (Quiver.Path i j) := hij
  have h2 : Nonempty (Quiver.Path j k) := hjk
  rcases h1 with ⟨p⟩
  rcases h2 with ⟨q⟩
  have h3 : Nonempty (Quiver.Path i k) := ⟨p.comp q⟩
  exact h3