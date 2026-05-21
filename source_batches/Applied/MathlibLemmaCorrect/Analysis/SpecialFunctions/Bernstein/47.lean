import Mathlib

-- 48. Pointwise convergence implies uniform convergence on a compact set under equicontinuity
lemma equicontinuous_tendsto_of_pointwise
    {X E : Type*} [TopologicalSpace X] [CompactSpace X]
    [UniformSpace E]
    (F : ℕ → X → E) (g : X → E)
    (heq : Equicontinuous F)
    (hpw : ∀ x, Tendsto (fun n => F n x) atTop (𝓝 (g x))) :
    Tendsto (fun n => F n) atTop (𝓝 g) := by
  sorry
