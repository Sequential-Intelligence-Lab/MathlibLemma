import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.nontrivial_of_two_orbits
    [Group G] [MulAction G α] {a b : α}
    (h : a ∉ MulAction.orbit G b) :
    Nontrivial α := by
  have h1 : a ≠ b := by
    by_contra h2
    have hb : a ∈ MulAction.orbit G b := by
      rw [show a = b by tauto]
      simp [MulAction.mem_orbit]
    have h2 : a ∉ MulAction.orbit G b := h
    contradiction
  exact ⟨a, b, h1⟩