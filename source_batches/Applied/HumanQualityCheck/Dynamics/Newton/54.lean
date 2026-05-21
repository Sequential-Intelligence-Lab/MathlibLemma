import Mathlib

open Polynomial

/-- A Newton step for a polynomial with real coefficients is a contraction mapping on a
sufficiently small ball around a simple real root. -/
lemma Polynomial.newtonMap_real_contraction_near_simple_root
    (P : ℝ[X]) (r : ℝ)
    (hr : eval r P = 0)
    (hderiv : eval r (Polynomial.derivative P) ≠ 0) :
    ∃ ε > 0, ∀ {x}, |x - r| < ε →
      |P.newtonMap x - r| ≤ (1 / 2) * |x - r| := by
  classical
  -- Work with `aeval` to reuse the calculus API, then `simp` back to `eval`.
  have hr' : aeval r P = 0 := by
    simpa using hr
  have hderiv' : aeval r (Polynomial.derivative P) ≠ 0 := by
    simpa using hderiv

  -- Auxiliary real functions.
  let f : ℝ → ℝ := fun x => aeval x P
  let g : ℝ → ℝ := fun x => aeval x (Polynomial.derivative P)
  let g2 : ℝ → ℝ := fun x => aeval x (Polynomial.derivative (Polynomial.derivative P))
  let N : ℝ → ℝ := fun x => x - f x / g x

  -- `newtonMap` agrees with `N` over `ℝ` since `Ring.inverse = Inv.inv` in a field.
  have hnewton : ∀ x, P.newtonMap x = N x := by
    intro x
    -- `Ring.inverse` equals `Inv.inv`, and `div_eq_mul_inv` converts to a quotient.
    simp [Polynomial.newtonMap, N, f, g, Ring.inverse_eq_inv, div_eq_mul_inv, mul_comm]

  have hg_r : g r ≠ 0 := by
    simpa [g] using hderiv'
  have hf_r : f r = 0 := by
    simpa [f] using hr'
  have hNr : N r = r := by
    simp [N, hf_r]

  -- Scalar derivative of `N` (valid when `g x ≠ 0`).
  have hN_hasDerivAt : ∀ x, g x ≠ 0 →
      HasDerivAt N (f x * g2 x / (g x) ^ 2) x := by
    intro x hx
    have hf : HasDerivAt f (g x) x := by
      simpa [f, g] using (P.hasDerivAt_aeval x)
    have hg : HasDerivAt g (g2 x) x := by
      simpa [g, g2] using ((Polynomial.derivative P).hasDerivAt_aeval x)
    have hid : HasDerivAt (fun y : ℝ => y) 1 x := by
      simpa using (hasDerivAt_id x)
    have hdiv : HasDerivAt (fun y : ℝ => f y / g y)
        (((g x) * (g x) - (f x) * (g2 x)) / (g x) ^ 2) x := by
      -- `HasDerivAt.fun_div` has the standard quotient rule.
      simpa [f, g] using (hf.fun_div hg hx)
    -- Combine and simplify the derivative.
    have hsub : HasDerivAt N (1 - (((g x) * (g x) - (f x) * (g2 x)) / (g x) ^ 2)) x := by
      simpa [N] using hid.sub hdiv
    -- `field_simp` turns the simplification into ring arithmetic.
    have hsimp :
        (1 - (((g x) * (g x) - (f x) * (g2 x)) / (g x) ^ 2)) = (f x * g2 x / (g x) ^ 2) := by
      field_simp [hx]
      ring
    -- Rewrite the derivative value.
    simpa [hsimp] using hsub

  -- Package scalar derivative as an `ℝ →L[ℝ] ℝ` map for the mean value theorem.
  let N' : ℝ → (ℝ →L[ℝ] ℝ) :=
    fun x => ContinuousLinearMap.smulRight (1 : ℝ →L[ℝ] ℝ) (f x * g2 x / (g x) ^ 2)

  -- Eventually `g x ≠ 0` near `r` by continuity.
  have hg_cont : ContinuousAt g r :=
    ((Polynomial.derivative P).hasDerivAt_aeval r).continuousAt
  have hg_event : ∀ᶠ x in nhds r, g x ≠ 0 :=
    hg_cont.eventually_ne hg_r

  -- `N` has an `FDeriv` within `univ` near `r`.
  have hder : ∀ᶠ x in nhdsWithin r Set.univ, HasFDerivWithinAt N (N' x) Set.univ x := by
    -- Turn an eventual statement on `𝓝 r` into one on `𝓝[univ] r`.
    simpa [nhdsWithin_univ] using (hg_event.mono fun x hx => by
      have hD : HasDerivAt N (f x * g2 x / (g x) ^ 2) x := hN_hasDerivAt x hx
      -- Convert `HasDerivAt` to `HasFDerivWithinAt`.
      simpa [N'] using (hD.hasFDerivAt.hasFDerivWithinAt (s := Set.univ)))

  -- Continuity of the derivative map at `r`.
  have hf_cont : ContinuousAt f r := (P.hasDerivAt_aeval r).continuousAt
  have hg2_cont : ContinuousAt g2 r :=
    ((Polynomial.derivative (Polynomial.derivative P)).hasDerivAt_aeval r).continuousAt
  have hscalar_cont : ContinuousAt (fun x => f x * g2 x / (g x) ^ 2) r := by
    -- All pieces are continuous; division is continuous since the denominator is nonzero at `r`.
    have hden : (g r) ^ 2 ≠ 0 := pow_ne_zero 2 hg_r
    have hnum : ContinuousAt (fun x => f x * g2 x) r := hf_cont.mul hg2_cont
    have hden_cont : ContinuousAt (fun x => (g x) ^ 2) r := hg_cont.pow 2
    exact hnum.div hden_cont hden
  have hN'_cont : ContinuousWithinAt N' Set.univ r := by
    -- Rewrite `N'` as a scalar multiple of the identity linear map; then continuity is immediate.
    have hN'_eq : N' = fun x => (f x * g2 x / (g x) ^ 2) • (1 : ℝ →L[ℝ] ℝ) := by
      funext x
      ext
      -- `smulRight` gives `y * scalar`, scalar multiplication gives `scalar * y`; commute in `ℝ`.
      simp [N', ContinuousLinearMap.smulRight_apply, mul_comm]
    have hcont_at : ContinuousAt (fun x => (f x * g2 x / (g x) ^ 2) • (1 : ℝ →L[ℝ] ℝ)) r :=
      hscalar_cont.smul continuousAt_const
    -- Convert `ContinuousAt` to `ContinuousWithinAt` on `univ`.
    simpa [hN'_eq, nhdsWithin_univ] using hcont_at.continuousWithinAt

  -- Apply the (local) mean value theorem to get a Lipschitz estimate with constant `1/2`.
  let K : NNReal := (1 : NNReal) / 2
  have hK : ‖N' r‖₊ < K := by
    -- `N' r = 0` since `f r = 0`.
    have : N' r = 0 := by
      ext
      simp [N', hf_r]
    have hnorm0 : ‖N' r‖₊ = 0 := by
      simp [this]
    -- Now it suffices to show `0 < 1/2` in `NNReal`.
    rw [hnorm0]
    simp [K]

  rcases (convex_univ.exists_nhdsWithin_lipschitzOnWith_of_hasFDerivWithinAt_of_nnnorm_lt
      (f := N) (f' := N') (x := r) (s := (Set.univ : Set ℝ)) hder hN'_cont K hK)
    with ⟨t, ht, hLip⟩
  have ht' : t ∈ nhds r := by
    simpa [nhdsWithin_univ] using ht
  rcases Metric.mem_nhds_iff.1 ht' with ⟨ε, εpos, hball⟩
  refine ⟨ε, εpos, ?_⟩
  intro x hx
  have hx' : dist x r < ε := by
    simpa [Real.dist_eq] using hx
  have hxmem : x ∈ t := hball hx'
  have hrmem : r ∈ t := by
    have : dist r r < ε := by simpa using εpos
    exact hball this
  have hnorm := (lipschitzOnWith_iff_norm_sub_le.1 hLip) hxmem hrmem
  -- Rewrite everything back in terms of `newtonMap` and `abs`.
  have : ‖P.newtonMap x - r‖ ≤ (K : ℝ) * ‖x - r‖ := by
    -- Replace `P.newtonMap` by `N` and use `N r = r`.
    simpa [hnewton x, hnewton r, hNr, N] using hnorm
  -- `‖·‖` on `ℝ` is `|·|`.
  simpa [Real.norm_eq_abs, K] using this
