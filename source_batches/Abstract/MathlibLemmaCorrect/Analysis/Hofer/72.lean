import Mathlib

/-- If a sequence in a metric space is Cauchy and has a subsequence converging to `x`,
then the whole sequence converges to `x`. -/
lemma CauchySeq.tendsto_of_hasSubseq_tendsto
    {X : Type*} [MetricSpace X]
    {u : ℕ → X} (hc : CauchySeq u)
    {φ : ℕ → ℕ} (hφ : StrictMono φ) {x : X}
    (hlim : Tendsto (fun n => u (φ n)) atTop (𝓝 x)) :
    Tendsto u atTop (𝓝 x) := by
  sorry
