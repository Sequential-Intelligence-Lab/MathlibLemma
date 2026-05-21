import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma function_extensionality {X Y : Type*} (f g : X → Y) : f = g ↔ ∀ x : X, f x = g x := by
  have h_main : f = g ↔ ∀ x : X, f x = g x := by
    constructor
    · -- Forward direction: if f = g, then ∀ x, f x = g x
      intro h
      intro x
      rw [h]
    · -- Backward direction: if ∀ x, f x = g x, then f = g
      intro h
      funext x
      apply h
  exact h_main