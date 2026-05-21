import Mathlib


theorem taylorWithin_const
    (E : Type _) [NormedAddCommGroup E] [NormedSpace ℝ E]
    (c : E) (n : ℕ) (s : Set ℝ) (x₀ : ℝ) :
    taylorWithin (fun _ => c) n s x₀ = PolynomialModule.single ℝ 0 c := by
  classical
  rw [taylorWithin]
  have hsum :
      (∑ k ∈ Finset.range (n + 1),
          (PolynomialModule.comp (Polynomial.X - Polynomial.C x₀))
            ((PolynomialModule.single ℝ k) (taylorCoeffWithin (fun _ : ℝ => c) k s x₀)))
        =
        (PolynomialModule.comp (Polynomial.X - Polynomial.C x₀))
          ((PolynomialModule.single ℝ 0) (taylorCoeffWithin (fun _ : ℝ => c) 0 s x₀)) := by
    refine Finset.sum_eq_single 0 ?_ ?_
    · intro k hk hk0
      rw [taylorCoeffWithin]
      have hIterDeriv : iteratedDerivWithin k (fun _ : ℝ ↦ c) s x₀ = 0 := by
        have hF : iteratedFDerivWithin ℝ k (fun _ : ℝ ↦ c) s = 0 :=
          iteratedFDerivWithin_const_of_ne (𝕜 := ℝ) (E := ℝ) (F := E) (n := k) hk0 c s
        have hFx : iteratedFDerivWithin ℝ k (fun _ : ℝ ↦ c) s x₀ = 0 := by
          simpa using congrArg (fun g => g x₀) hF
        have hEq :=
          (iteratedFDerivWithin_apply_eq_iteratedDerivWithin_mul_prod (𝕜 := ℝ) (n := k)
            (f := fun _ : ℝ ↦ c) (s := s) (x := x₀) (m := fun _ => (1 : ℝ)))
        have : 0 = (∏ _i : Fin k, (1 : ℝ)) • iteratedDerivWithin k (fun _ : ℝ ↦ c) s x₀ := by
          simpa [hFx] using hEq
        simpa using this.symm
      simp [hIterDeriv]
    · intro h0
      exfalso
      exact h0 (by simp)
  -- reduce to the `k = 0` term, then simplify
  calc
    (∑ k ∈ Finset.range (n + 1),
        (PolynomialModule.comp (Polynomial.X - Polynomial.C x₀))
          ((PolynomialModule.single ℝ k) (taylorCoeffWithin (fun _ : ℝ => c) k s x₀)))
        =
        (PolynomialModule.comp (Polynomial.X - Polynomial.C x₀))
          ((PolynomialModule.single ℝ 0) (taylorCoeffWithin (fun _ : ℝ => c) 0 s x₀)) := hsum
    _ = PolynomialModule.single ℝ 0 c := by
      rw [taylorCoeffWithin]
      simp
      apply Finsupp.ext
      intro n
      simp [PolynomialModule.lsingle_apply, PolynomialModule.single_apply]
