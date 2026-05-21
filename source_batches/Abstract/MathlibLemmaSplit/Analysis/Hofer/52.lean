import Mathlib

/-- If `f : X → ℝ` is continuous and bounded below, then the infimum over a compact set
is attained. -/
lemma isClosed_setOf_min_on_compact
    {X : Type*} [TopologicalSpace X]
    [T1Space X] {f : X → ℝ} (hf : Continuous f)
    {K : Set X} (hK : IsCompact K) :
    ∃ x ∈ K, ∀ y ∈ K, f x ≤ f y := by
  sorry
