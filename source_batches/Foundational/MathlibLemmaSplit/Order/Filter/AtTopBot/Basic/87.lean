import Mathlib

lemma Filter.tendsto_comp_val_Ioi_atTop' {α β}
    [Preorder α] [IsDirected α (· ≤ ·)] [NoMaxOrder α]
    {a : α} {f : Ioi a → β} {l : Filter β} :
    Filter.Tendsto f Filter.atTop l ↔
      Filter.Tendsto (fun x : α => f ⟨x, ?_⟩) Filter.atTop l := by
  sorry
