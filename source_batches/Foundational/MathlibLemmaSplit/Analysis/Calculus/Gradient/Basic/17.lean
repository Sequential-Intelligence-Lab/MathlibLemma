import Mathlib

theorem HasGradientAt.smul_const
    {α : Type*} [NormedRing α] [SMulCommClass 𝕜 α 𝕜]
    {c : 𝕜}
    (h : HasGradientAt f f' x) :
    HasGradientAt (fun y => c • f y) (c • f') x := by
  sorry
