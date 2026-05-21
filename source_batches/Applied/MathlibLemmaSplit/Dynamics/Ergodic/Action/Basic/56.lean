import Mathlib

/-- If a group acts isometrically on a metric measure space and the action is
ergodic, then the set of points with almost periodic orbits has full measure or
zero measure. -/
lemma ergodicSMul_almost_periodic_orbits_0_or_1
    {G α : Type*} [Group G] [MulAction G α]
    [MetricSpace α] [MeasurableSpace α]
    (μ : Measure α) [ErgodicSMul G α μ]
    (h_isom : ∀ g : G, Isometry (fun x : α => g • x)) :
    μ {x | ∀ ε > 0, {g : G | dist x (g • x) < ε}.Infinite} = 0 ∨
    μ {x | ∀ ε > 0, {g : G | dist x (g • x) < ε}.Infinite} = μ univ := by
  sorry
