import Mathlib

lemma RingHom.IsBoundedWrt_neg {α : Type*} [Ring α]
    {nα : α → ℝ} {β : Type*} [Ring β] {nβ : β → ℝ}
    {f : α →+* β}
    (hf : RingHom.IsBoundedWrt nα nβ f) :
    RingHom.IsBoundedWrt nα nβ (-f) := by
  sorry
