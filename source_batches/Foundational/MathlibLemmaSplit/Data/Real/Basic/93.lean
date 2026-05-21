import Mathlib

lemma RingHom.IsBoundedWrt_mul_const {α β : Type*} [Ring α] [Ring β]
    (nα : α → ℝ) (nβ : β → ℝ) (f : α →+* β) (c : β) :
    RingHom.IsBoundedWrt nα nβ f →
      RingHom.IsBoundedWrt nα nβ
        (f.comp (RingHom.mul (RingHom.id α) c)) := by
  sorry
