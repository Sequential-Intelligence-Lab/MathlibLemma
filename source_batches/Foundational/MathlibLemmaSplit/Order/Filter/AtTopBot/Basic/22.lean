import Mathlib

lemma Filter.tendsto_atBot_of_subseq_tendsto {α β}
    [Preorder α] [IsDirected α (· ≥ ·)]
    {f : α → β} {g : ℕ → α} {l : Filter β}
    (hg : Filter.Tendsto g Filter.atTop Filter.atBot)
    (hfg : Filter.Tendsto (fun n => f (g n)) Filter.atTop l)
    (hfmono : Monotone f) :
    Filter.Tendsto f Filter.atBot l := by
  sorry
