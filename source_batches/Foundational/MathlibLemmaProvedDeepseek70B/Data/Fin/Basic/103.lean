import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.cast_mono {m n : ℕ} (h : m ≤ n) :
    (Fin.castLE h : Fin m → Fin n) = fun i => ⟨i.val, Nat.lt_of_lt_of_le i.isLt h⟩ := by
  ext i
  -- We need to show that for every i : Fin m, Fin.castLE h i equals ⟨i.val, Nat.lt_of_lt_of_le i.isLt h⟩.
  -- The `ext` tactic extends the equality to the level of the elements of the finite types.
  simp [Fin.castLE]
  -- Simplify the expression using the definition of Fin.castLE.
  -- This step reveals that Fin.castLE h i is indeed ⟨i.val, Nat.lt_of_lt_of_le i.isLt h⟩.
  <;> rfl