import Mathlib

theorem gradient_normSq
    [IsROrC 𝕜] (x : F) :
    ∇ (fun y : F => ⟪y, y⟫) x = (2 : 𝕜) • x := by
  sorry
