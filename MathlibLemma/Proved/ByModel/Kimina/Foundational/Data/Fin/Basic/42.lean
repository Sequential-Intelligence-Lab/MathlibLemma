import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Fin.exists_eq_val {n : ℕ} (i : Fin n) : ∃ k : { k : ℕ // k < n }, i = ⟨k, k.property⟩ := by
  refine ⟨⟨i.val, i.isLt⟩, ?_⟩
  · -- Show that i = ⟨⟨i.val, i.isLt⟩, i.isLt⟩
    simp [Fin.ext_iff, Subtype.ext_iff]