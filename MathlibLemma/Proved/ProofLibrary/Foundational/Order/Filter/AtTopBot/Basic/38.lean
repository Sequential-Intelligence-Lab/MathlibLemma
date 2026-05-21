import Mathlib

lemma Filter.tendsto_atTop_iff_eventually_ge {α β}
    [Preorder α] [IsDirected α (· ≤ ·)]
    [Preorder β] {f : α → β} {b : β} :
    Filter.Tendsto f Filter.atTop Filter.atTop ↔
      ∀ b₀, ∀ᶠ a in Filter.atTop, b₀ ≤ f a := by
  constructor
  · -- → direction
    intro h
    -- specialize the general lemma with l := atTop
    have h' := (Filter.tendsto_atTop.1 h)
    simpa using h'
  · -- ← direction
    intro h
    -- use the converse lemma
    exact Filter.tendsto_atTop.2 h
