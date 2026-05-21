import Mathlib

lemma RingHom.IsBoundedWrt_const {α β : Type*} [Ring α] [Ring β]
    (nα : α → ℝ) (nβ : β → ℝ) (c : β) :
    RingHom.IsBoundedWrt nα nβ
      (RingHom.comp (RingHom.id α) (RingHom.intCast β)) := by
  sorry
