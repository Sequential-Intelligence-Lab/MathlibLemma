import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem toLeft_image_sumComm_eq_toRight {α β}
    [DecidableEq (α ⊕ β)] [DecidableEq (β ⊕ α)]
    (u : Finset (α ⊕ β)) :
    (u.image (Equiv.sumComm _ _)).toLeft = u.toRight := by
  have h2 : ∀ b : β, (b ∈ (u.image (Equiv.sumComm α β)).toLeft) ↔ (b ∈ u.toRight) := by
    intro b
    have h3 : (b ∈ (u.image (Equiv.sumComm α β)).toLeft) ↔ (Sum.inl b ∈ u.image (Equiv.sumComm α β)) := by
      simp [Finset.mem_toLeft]
    have h4 : (b ∈ u.toRight) ↔ (Sum.inr b ∈ u) := by
      simp [Finset.mem_toRight]
    rw [h3, h4]
    have h5 : (Sum.inl b ∈ u.image (Equiv.sumComm α β)) ↔ (Sum.inr b ∈ u) := by
      have h6 : (Sum.inl b ∈ u.image (Equiv.sumComm α β)) ↔ (∃ y ∈ u, Equiv.sumComm α β y = Sum.inl b) := by
        simp [Finset.mem_image]
      rw [h6]
      constructor
      · -- Assume there exists y in u such that Equiv.sumComm α β y = Sum.inl b
        rintro ⟨y, hy, heq⟩
        have h7 : y = Sum.inr b := by
          have h8 : Equiv.sumComm α β y = Sum.inl b := heq
          rcases y with y | y
          · -- Case where y is Sum.inl a
            exfalso
            simp [Equiv.sumComm_apply] at h8
          · -- Case where y is Sum.inr b
            simp [Equiv.sumComm_apply] at h8 ⊢
            all_goals
              try { tauto }
        have h9 : Sum.inr b ∈ u := by
          rw [show y = Sum.inr b by exact h7] at hy
          exact hy
        exact h9
      · -- Assume Sum.inr b ∈ u
        intro h
        refine ⟨Sum.inr b, h, ?_⟩
        simp [Equiv.sumComm_apply]
    exact h5
  ext b
  simp [h2]
