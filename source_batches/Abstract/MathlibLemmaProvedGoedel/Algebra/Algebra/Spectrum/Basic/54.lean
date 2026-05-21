import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma spectrum.nonempty_iff
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A] :
    ∀ a : A, (spectrum R a).Nonempty ↔ resolventSet R a ≠ Set.univ := by
  intro a
  have h_main : (spectrum R a).Nonempty ↔ resolventSet R a ≠ Set.univ := by
    sorry
  sorry