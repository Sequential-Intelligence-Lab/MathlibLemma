import Mathlib

lemma RingHom.IsBoundedWrt_zero {α β : Type*} [Ring α] [Ring β] (nα : α → ℝ) (nβ : β → ℝ) :
    RingHom.IsBoundedWrt nα nβ (0 : α →+* β) := by
  sorry
