import Mathlib

lemma Filter.tendsto_atBot_of_sandwich {α β}
    [Preorder α] [IsDirected α (· ≥ ·)]
    [Preorder β] [IsDirected β (· ≥ ·)]
    {f g h : α → β}
    (hg : Filter.Tendsto g Filter.atBot Filter.atBot)
    (hh : Filter.Tendsto h Filter.atBot Filter.atBot)
    (h_between : ∀ᶠ a in Filter.atBot, g a ≤ f a ∧ f a ≤ h a) :
    Filter.Tendsto f Filter.atBot Filter.atBot := by
  -- Use the characterization of tendsto to atBot via pointwise inequalities.
  refine Filter.tendsto_atBot.2 ?_
  intro b
  -- From `hh : Tendsto h atBot atBot`, we know `h a ≤ b` eventually.
  have hb : ∀ᶠ a in Filter.atBot, h a ≤ b :=
    (Filter.tendsto_atBot.1 hh) b
  -- From the sandwich condition, we extract `f a ≤ h a` eventually.
  have hfh : ∀ᶠ a in Filter.atBot, f a ≤ h a :=
    h_between.mono (by
      intro a ha
      exact ha.2)
  -- Combine `f a ≤ h a` and `h a ≤ b` to obtain `f a ≤ b` eventually.
  have hfb : ∀ᶠ a in Filter.atBot, f a ≤ b :=
    (hfh.and hb).mono (by
      intro a ha
      exact le_trans ha.1 ha.2)
  exact hfb
