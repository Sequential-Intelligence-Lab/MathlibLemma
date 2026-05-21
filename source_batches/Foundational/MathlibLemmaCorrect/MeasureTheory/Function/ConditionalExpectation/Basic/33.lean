import Mathlib

lemma condExp_prod_space {α β E 𝕜} [RCLike 𝕜]
    {mα : MeasurableSpace α} {mβ : MeasurableSpace β}
    {μ : Measure α} {ν : Measure β}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f : α × β → E) (m : MeasurableSpace (α × β)) :
    (μ.prod ν)[f|m] = fun x ↦ (μ.prod ν)[f|m] x := by
  sorry
