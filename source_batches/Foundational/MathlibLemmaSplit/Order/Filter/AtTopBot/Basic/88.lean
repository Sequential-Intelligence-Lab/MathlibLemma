import Mathlib

lemma Filter.tendsto_comp_val_Iio_atBot' {α β}
    [Preorder α] [IsDirected α (· ≥ ·)] [NoMinOrder α]
    {a : α} {f : Iio a → β} {l : Filter β} :
    Filter.Tendsto f Filter.atBot l ↔
      Filter.Tendsto (fun x : α => f ⟨x, ?_⟩) Filter.atBot l := by
  sorry
