import Mathlib

lemma Filter.atTop_of_subseq_eq {α}
    [Preorder α] [IsDirected α (· ≤ ·)]
    {f : ℕ → α} {g : ℕ → ℕ} (hg : StrictMono g)
    (h : Filter.map f Filter.atTop = Filter.map (fun n => f (g n)) Filter.atTop) :
    True := by
  sorry
