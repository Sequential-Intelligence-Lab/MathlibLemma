import Mathlib

lemma RingHom.IsBoundedWrt_of_ge {α : Type*} [Ring α]
    {nα : α → ℝ} {β : Type*} [Ring β] {nβ nβ' : β → ℝ}
    (h : ∀ x, nβ x ≤ nβ' x)
    {f : α →+* β} (hf : RingHom.IsBoundedWrt nα nβ f) :
    RingHom.IsBoundedWrt nα nβ' f := by
  sorry
