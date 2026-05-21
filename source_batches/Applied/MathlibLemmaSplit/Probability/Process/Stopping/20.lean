import Mathlib

-- 21. Monotonicity of stopped times yields monotonicity of stopped values for monotone processes.
lemma stoppedValue_mono_in_time
  {Ω ι β : Type*} [LinearOrder ι] [Nonempty ι]
  (u : ι → Ω → β) (τ₁ τ₂ : Ω → WithTop ι)
  (hmono : ∀ ω, Monotone fun t => u t ω)
  (hle : ∀ ω, τ₁ ω ≤ τ₂ ω) :
  ∀ ω, u (τ₁ ω).untopA ω ≤ u (τ₂ ω).untopA ω := by
  sorry
