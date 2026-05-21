
-/

/-! #### Measure / probability / truncation / integrability -/
lemma IdentDistrib.smul
    {α β 𝕜 E} [MeasurableSpace α] [MeasurableSpace β]
    [MeasurableSpace E] [NormedRing 𝕜] [SMul 𝕜 E]
    {μ : Measure α} {ν : Measure β}
    {X : α → E} {Y : β → E} (c : 𝕜)
    (h : IdentDistrib X Y μ ν) :
    IdentDistrib (fun x => c • X x) (fun y => c • Y y) μ ν := by
  sorry

/-! #### Martingale-like / sum / variance / second moments -/
