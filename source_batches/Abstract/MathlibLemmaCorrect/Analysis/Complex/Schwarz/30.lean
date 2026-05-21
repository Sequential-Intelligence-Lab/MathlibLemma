import Mathlib

/-- If a holomorphic map on the unit disk has derivative of modulus at most `k < 1` everywhere,
then its iterates converge uniformly on compact subsets to a constant. -/
lemma tendsto_iterate_const_of_deriv_norm_le_k_lt_one
    {f : ℂ → ℂ} (k : ℝ)
    (hk0 : 0 ≤ k) (hk1 : k < 1)
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (h_maps : Set.MapsTo f (Metric.ball 0 1) (Metric.ball 0 1))
    (hbound : ∀ z ∈ Metric.ball 0 1, ‖deriv f z‖ ≤ k) :
    ∀ K ⊆ Metric.ball 0 1, IsCompact K →
      ∃ c : ℂ, Tendsto (fun n : ℕ => fun z : K => (fun^[n] f) z) atTop
        (𝓝 fun _ => c) := by
  sorry
