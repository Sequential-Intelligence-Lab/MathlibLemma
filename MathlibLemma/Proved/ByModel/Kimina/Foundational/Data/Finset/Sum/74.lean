import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma toLeft_biUnion {α β γ}
    [DecidableEq α] [DecidableEq β] [DecidableEq γ] [DecidableEq (α ⊕ β)]
    (s : Finset γ) (f : γ → Finset (α ⊕ β)) :
    (s.biUnion f).toLeft = s.biUnion (fun i => (f i).toLeft) := by
  have h1 : ∀ s : Finset γ, (s.biUnion f).toLeft = s.biUnion (fun i => (f i).toLeft) := by
    intro s
    induction s using Finset.induction_on with
    | empty =>
      simp [Finset.toLeft]
    | insert h s ih =>
      simp [Finset.biUnion_insert, Finset.toLeft_union, ih]
      all_goals try { aesop }
  apply h1 s