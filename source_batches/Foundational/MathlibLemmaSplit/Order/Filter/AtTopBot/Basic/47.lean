import Mathlib

lemma Filter.tendsto_atBot_of_monotone_subseq_nat {α}
    [Preorder α] [IsDirected α (· ≥ ·)]
    {f : ℕ → α} {φ : ℕ → ℕ}
    (hφ : StrictMono φ)
    (hf : Filter.Tendsto (fun n => f (φ n)) Filter.atTop Filter.atBot) :
    Filter.Tendsto f Filter.atTop Filter.atBot := by
  sorry
