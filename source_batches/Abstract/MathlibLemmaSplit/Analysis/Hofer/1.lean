import Mathlib

/-- If a sequence is Cauchy and has a convergent subsequence, then the sequence converges
to the same limit. -/
lemma CauchySeq.tendsto_of_subseq_tendsto {X : Type*} [MetricSpace X]
    {u : ℕ → X} (hc : CauchySeq u)
    {φ : ℕ → ℕ} (hφ : StrictMono φ)
    {x : X} (hsub : Tendsto (u ∘ φ) atTop (𝓝 x)) :
    Tendsto u atTop (𝓝 x) := by
  sorry
