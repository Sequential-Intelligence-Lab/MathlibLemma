import Mathlib

lemma Filter.tendsto_atTop_max {α β}
    [Preorder α] [IsDirected α (· ≤ ·)]
    [LinearOrder β]
    {f g : α → β}
    (hf : Filter.Tendsto f Filter.atTop Filter.atTop)
    (hg : Filter.Tendsto g Filter.atTop Filter.atTop) :
    Filter.Tendsto (fun a => max (f a) (g a)) Filter.atTop Filter.atTop := by
  -- Use the characterization of `tendsto _ _ atTop` via eventual lower bounds
  refine Filter.tendsto_atTop.2 ?_
  intro b
  -- From `hf`, we know that eventually `b ≤ f a`
  have hf' : ∀ᶠ a in Filter.atTop, b ≤ f a :=
    Filter.tendsto_atTop.1 hf b
  -- Strengthen this to an eventual bound by `max (f a) (g a)`
  refine hf'.mono ?_
  intro a hba
  exact le_max_of_le_left hba
