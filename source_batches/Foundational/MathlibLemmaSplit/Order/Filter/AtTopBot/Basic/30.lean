import Mathlib

lemma Filter.tendsto_atBot_prod {α β γ}
    [Preorder α] [IsDirected α (· ≥ ·)]
    [Preorder β] [IsDirected β (· ≥ ·)]
    {f : γ → α} {g : γ → β} {l : Filter γ} :
    Filter.Tendsto (fun x => (f x, g x)) l Filter.atBot ↔
      Filter.Tendsto f l Filter.atBot ∧
      Filter.Tendsto g l Filter.atBot := by
  sorry
