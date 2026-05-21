import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma support_subset_iff {α β} [Zero β] (f g : α → β) :
    (Function.support f ⊆ Function.support g) ↔
      ∀ x, g x = 0 → f x = 0 := by
  classical
  constructor
  · -- (→) direction
    intro h x hxg
    by_contra hfx
    have hx_in_f : x ∈ Function.support f := by
      -- This is equivalently `f x ≠ 0`
      simp [Function.support, hfx]  -- from hfx : f x ≠ 0
    have hx_in_g : x ∈ Function.support g := h hx_in_f
    have : g x ≠ 0 := by
      simpa [Function.support] using hx_in_g
    exact this (by simpa [hxg])
  · -- (←) direction
    intro h x hx_in_f
    -- From membership in support f, get f x ≠ 0
    have hfne : f x ≠ 0 := by
      simpa [Function.support] using hx_in_f
    -- Show x ∈ support g, i.e. g x ≠ 0
    have hgne : g x ≠ 0 := by
      intro hg0
      have : f x = 0 := h x hg0
      exact hfne this
    show x ∈ Function.support g
    simpa [Function.support] using hgne
