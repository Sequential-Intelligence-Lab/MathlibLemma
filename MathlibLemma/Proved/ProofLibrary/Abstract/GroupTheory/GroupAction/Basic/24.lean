import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {G α β : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.stabilizer_congr
    [Group G] [MulAction G α] [MulAction G β]
    (f : α ≃ β) (hf : ∀ (g : G) (a : α), f (g • a) = g • f a) (a : α) :
    MulAction.stabilizer G (f a) = MulAction.stabilizer G a := by
  ext g
  simp only [Set.mem_setOf_eq, MulAction.mem_stabilizer_iff]
  constructor
  · -- Assume g ∈ stabilizer of f(a)
    intro h
    have h1 : f (g • a) = f a := by
      calc
        f (g • a) = g • f a := hf g a
        _ = f a := by rw [h]
    have h2 : g • a = a := by
      apply f.injective
      exact h1
    exact h2
  · -- Assume g ∈ stabilizer of a
    intro h
    have h1 : f (g • a) = g • f a := hf g a
    have h2 : f (g • a) = f a := by
      rw [show g • a = a by exact h]
    calc
      g • f a = f (g • a) := by rw [h1]
      _ = f a := h2
