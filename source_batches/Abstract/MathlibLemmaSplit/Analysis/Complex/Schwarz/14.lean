import Mathlib

/-- A complex differentiable map with strictly bounded derivative norm on a connected open set is
strictly contracting in the large, i.e., powers of the map converge uniformly on compacts to a
constant. -/
lemma tendsto_iterate_to_constant_of_deriv_norm_lt_one
    {f : ℂ → ℂ} {U : Set ℂ}
    (hUopen : IsOpen U) (hUconn : IsConnected U)
    (hDiff : DifferentiableOn ℂ f U)
    (h_maps : Set.MapsTo f U U)
    (hbound : ∀ z ∈ U, ‖deriv f z‖ < 1) :
    ∀ K ⊆ U, IsCompact K →
      ∃ c : ℂ, Tendsto (fun n : ℕ => fun z : K => (fun^[n] f) z) atTop
        (𝓝 fun _ => c) := by
  sorry
