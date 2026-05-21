import Mathlib

lemma RingHom.IsBoundedWrt_mul {α : Type*} [Ring α]
    {nα : α → ℝ} {β : Type*} [Ring β] {nβ : β → ℝ}
    {f g : α →+* β}
    (hf : RingHom.IsBoundedWrt nα nβ f)
    (hg : RingHom.IsBoundedWrt nα nβ g) :
    RingHom.IsBoundedWrt nα nβ
      (f * g) := by
  sorry
