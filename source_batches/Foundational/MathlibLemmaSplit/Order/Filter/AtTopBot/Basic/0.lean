import Mathlib

lemma Filter.atTop_antitone {α β} [Preorder α] [IsDirected α (· ≤ ·)] [Preorder β]
    {f g : α → β} (hf : Antitone f) (hg : Antitone g)
    (h : ∀ᶠ x in Filter.atTop, f x ≤ g x) :
    Filter.Tendsto (fun x => f x - g x) Filter.atTop Filter.atTop := by
  sorry
