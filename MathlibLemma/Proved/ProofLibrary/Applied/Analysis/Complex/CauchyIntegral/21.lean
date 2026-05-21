import Mathlib

/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.mem_sphere_iff {c z : ℂ} {r : ℝ} :
    z ∈ Metric.sphere c r ↔ ‖z - c‖ = r :=
by
  -- `Metric.sphere c r` is `{z | dist z c = r}`, and on ℂ we have
  -- `dist z c = ‖z - c‖`.
  simpa [Metric.sphere, dist_eq_norm_sub]
