import Mathlib

/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/

-- 67: Fourier transform of integrable radial function on ℝ^n is radial
lemma Real.fourierIntegral_radial_is_radial
  {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V]
  (f : V → ℂ)
  (h_radial : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
  (hf : MeasureTheory.Integrable f) :
  ∀ x y, ‖x‖ = ‖y‖ → Real.fourierIntegral f x = Real.fourierIntegral f y := by
  classical
  intro x y hxy

  /- Step 1: obtain an orthogonal linear isometry equivalence U with U x = y. -/
  -- This uses a (hypothetical) lemma asserting that in a finite-dimensional
  -- real inner product space, two vectors of the same norm can be related
  -- by a linear isometry.
  obtain ⟨U, hUx⟩ :
      ∃ U : V ≃ₗᵢ[ℝ] V, U x = y := by
    -- Here you should use the appropriate construction from your local
    -- Fourier-analytic or inner-product-space API, e.g. a Householder
    -- reflection or rotation lemma.
    --
    -- In this placeholder skeleton we use `sorry` to indicate the missing
    -- construction.
    sorry

  /- Step 2: use invariance of the Fourier integral under U. -/
  -- We expect a lemma of the form:
  --   Real.fourierIntegral_comp_linearIsometryEquiv
  -- saying
  --   Real.fourierIntegral f (U x)
  --     = Real.fourierIntegral (fun v => f (U v)) x
  have h_Fourier_U :
      Real.fourierIntegral f (U x)
        = Real.fourierIntegral (fun v => f (U v)) x := by
    -- This should be proved via a change-of-variables theorem for
    -- the Fourier integral under the measure-preserving linear isometry `U`.
    sorry

  /- Step 3: use radiality of f to show f ∘ U = f. -/
  have hUrad : ∀ v, f (U v) = f v := by
    intro v
    -- since U is an isometry, it preserves norms
    have hnormUv : ‖U v‖ = ‖v‖ := by
      simpa using (U.norm_map v)
    exact h_radial (U v) v hnormUv

  have h_comp_eq : (fun v => f (U v)) = f := by
    funext v
    exact hUrad v

  /- Step 4: combine the pieces. -/
  -- We have y = U x:
  have hy : y = U x := hUx.symm

  calc
    Real.fourierIntegral f x
        = Real.fourierIntegral (fun v => f (U v)) x := by
            simpa [h_comp_eq]  -- f ∘ U = f
    _   = Real.fourierIntegral f (U x) := h_Fourier_U.symm
    _   = Real.fourierIntegral f y := by simpa [hy]

/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/

-- 67: Fourier transform of integrable radial function on ℝ^n is radial
lemma Real.fourierIntegral_radial_is_radial_real
  (f : ℝ → ℂ)
  (h_radial : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
  (hf : MeasureTheory.Integrable f) :
  ∀ x y, ‖x‖ = ‖y‖ → Real.fourierIntegral f x = Real.fourierIntegral f y := by
  -- This is a direct specialization of the general lemma to V = ℝ.
  have h := Real.fourierIntegral_radial_is_radial
    (V := ℝ) f h_radial hf
  -- The goal and `h` have the same type (up to definitional equality), so:
  simpa using h