import Mathlib

lemma Filter.tendsto_atTop_of_sandwich {α β}
    [Preorder α] [IsDirected α (· ≤ ·)]
    [Preorder β] [IsDirected β (· ≤ ·)]
    {f g h : α → β}
    (hg : Filter.Tendsto g Filter.atTop Filter.atTop)
    (hh : Filter.Tendsto h Filter.atTop Filter.atTop)
    (h_between : ∀ᶠ a in Filter.atTop, g a ≤ f a ∧ f a ≤ h a) :
    Filter.Tendsto f Filter.atTop Filter.atTop := by
  -- Use the characterization of tendsto to atTop via eventual lower bounds.
  refine Filter.tendsto_atTop.2 ?_
  intro b
  -- From `hg : Tendsto g atTop atTop`, get eventual `b ≤ g a`.
  have hg_lower : ∀ b : β, ∀ᶠ a in Filter.atTop, b ≤ g a :=
    Filter.tendsto_atTop.1 hg
  have h1 : ∀ᶠ a in Filter.atTop, b ≤ g a := hg_lower b
  -- From the sandwich hypothesis, get eventual `g a ≤ f a`.
  have h2 : ∀ᶠ a in Filter.atTop, g a ≤ f a :=
    h_between.mono (fun a ha => ha.1)
  -- Combine them to obtain eventual `b ≤ f a`.
  have h := h1.and h2
  exact h.mono (fun a ha => le_trans ha.1 ha.2)
