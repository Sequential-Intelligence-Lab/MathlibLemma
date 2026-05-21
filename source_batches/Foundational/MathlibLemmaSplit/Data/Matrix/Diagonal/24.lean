import Mathlib

lemma diagonal_map_mul [Zero α] [Zero β] [DecidableEq n]
    {f : α → β} (hf : f 0 = 0) (d₁ d₂ : n → α) :
    (diagonal d₁ ⬝ diagonal d₂).map f = diagonal (fun i => f (d₁ i * d₂ i)) := by
  sorry
