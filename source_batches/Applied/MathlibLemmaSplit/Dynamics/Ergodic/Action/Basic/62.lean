import Mathlib

/-- If a sequence of invariant probability measures converges weakly to µ and
the action is ergodic w.r.t. each measure, then the action is ergodic w.r.t. µ. -/
lemma ergodicSMul_of_weak_limit
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) (μn : ℕ → Measure α)
    [IsProbabilityMeasure μ] [SMulInvariantMeasure G α μ]
    (hμn_prob : ∀ n, IsProbabilityMeasure (μn n))
    (hμn_inv : ∀ n, SMulInvariantMeasure G α (μn n))
    (hμn_erg : ∀ n, ErgodicSMul G α (μn n))
    (h_weak : Tendsto (fun n => μn n) atTop (𝓝 μ)) :
    ErgodicSMul G α μ := by
  sorry
