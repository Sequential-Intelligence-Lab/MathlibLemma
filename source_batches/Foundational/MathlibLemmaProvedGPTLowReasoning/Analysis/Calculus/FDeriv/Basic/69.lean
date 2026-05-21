import Mathlib

theorem HasFDerivAtFilter.comp_tendsto_closedBall_centered'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E E' F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : E' → F} {g : E → E'} {x : E}
    {f' : E' →L[𝕜] F} {g' : E →L[𝕜] E'}
    {L : Filter E} {r : ℝ}
    (hf : HasFDerivAtFilter f f' (g x) (Filter.map g L))
    (hg : HasFDerivAtFilter g g' x L)
    (hbounded : ∀ᶠ y in L, y ∈ Metric.ball x r) :
    HasFDerivAtFilter (fun y => f (g y)) (f'.comp g') x L := by
  -- We use the standard composition lemma `hf.comp x hg`, which requires
  -- a `Tendsto g L (Filter.map g L)` hypothesis. This holds for any `g` and `L`.
  have h_tendsto : Filter.Tendsto g L (Filter.map g L) := by
    -- Unfold the definition of `Tendsto` for filters.
    refine Filter.tendsto_def.mpr ?_
    intro s hs
    -- By definition, membership in `map g L` is exactly preimage membership in `L`.
    simpa [Filter.mem_map] using hs

  -- Apply the composition lemma with the `Tendsto` we just proved.
  have hcomp := (hf.comp x hg) h_tendsto

  -- Rewrite `f ∘ g` as `fun y => f (g y)` in the conclusion.
  simpa [Function.comp] using hcomp