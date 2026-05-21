import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 3. Dual vector separates a point and a closed proper submodule
lemma exists_dual_vector_separating_submodule {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (p : Submodule 𝕜 E) (hp : p ≠ ⊤) (hclosed : IsClosed (p : Set E))
    {x : E} (hx : x ∉ p) :
    ∃ g : StrongDual 𝕜 E, ‖g‖ = 1 ∧ g x ≠ 0 ∧ ∀ y ∈ p, g y = 0 := by
  classical
  haveI : IsClosed (p : Set E) := hclosed

  -- Work in the quotient `E ⧸ p` and pull back a separating functional.
  set xq : E ⧸ p := Submodule.Quotient.mk x
  have hxq : xq ≠ 0 := by
    intro hx0
    have : x ∈ p := (Submodule.Quotient.mk_eq_zero (p := p) (x := x)).1 hx0
    exact hx this

  -- A continuous linear projection `E →L[𝕜] E ⧸ p`.
  let q : E →L[𝕜] (E ⧸ p) :=
    (p.mkQ).mkContinuous 1 (by
      intro z
      -- `‖mk z‖ ≤ ‖z‖`
      simpa [Submodule.mkQ_apply, one_mul] using (Submodule.Quotient.norm_mk_le (S := p) z))

  -- Hahn–Banach on the quotient gives a norm-1 functional nonzero on `xq`.
  obtain ⟨g₀, hg₀_norm, hg₀x⟩ : ∃ g₀ : StrongDual 𝕜 (E ⧸ p), ‖g₀‖ = 1 ∧ g₀ xq = ‖xq‖ :=
    exists_dual_vector 𝕜 xq hxq

  let g : StrongDual 𝕜 E := g₀.comp q

  have hgx : g x ≠ 0 := by
    -- g x = g₀ (mk x) = ‖mk x‖ ≠ 0
    have hxq_norm : ‖xq‖ ≠ 0 := by
      simpa [norm_eq_zero] using hxq
    have : g x = (‖xq‖ : 𝕜) := by
      -- unfold and rewrite `q x = xq`
      simpa [g, q, xq, Submodule.mkQ_apply] using hg₀x
    -- coe of a nonzero real into `𝕜` is nonzero
    simpa [this] using (show (‖xq‖ : 𝕜) ≠ 0 from (RCLike.ofReal_eq_zero.not).2 hxq_norm)

  have hgp : ∀ y ∈ p, g y = 0 := by
    intro y hy
    -- `q y = 0` in the quotient
    have : q y = 0 := by
      -- `mk y = 0` iff `y ∈ p`
      -- `q` is `mkQ` made continuous
      simpa [q, Submodule.mkQ_apply] using (Submodule.Quotient.mk_eq_zero (p := p) (x := y)).2 hy
    simpa [g, this]

  -- Normalize to have norm exactly `1`.
  have hg_ne : g ≠ 0 := by
    intro h0
    exact hgx (by simpa [h0])
  have hgnorm_ne : ‖g‖ ≠ 0 := by
    simpa [norm_eq_zero] using hg_ne
  let a : 𝕜 := (‖g‖)⁻¹
  have ha : a ≠ 0 := by
    -- `a = ((‖g‖ : 𝕜)⁻¹)`, and `‖g‖ ≠ 0`
    have : ((‖g‖ : 𝕜) : 𝕜) ≠ 0 := (RCLike.ofReal_eq_zero.not).2 hgnorm_ne
    simpa [a] using inv_ne_zero this
  refine ⟨a • g, ?_, ?_, ?_⟩
  · -- ‖a • g‖ = 1
    have hgpos : 0 < ‖g‖ := norm_pos_iff.2 hg_ne
    -- `‖(‖g‖)⁻¹‖ = (‖g‖)⁻¹` since `‖g‖ > 0`
    simp [a, norm_smul, hgpos.ne', hgpos.le]
  · -- (a • g) x ≠ 0
    -- `((a • g) x) = a * g x`
    simpa [ha, mul_ne_zero] using (mul_ne_zero ha hgx)
  · -- vanishes on p
    intro y hy
    simp [hgp y hy]
