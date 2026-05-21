import Mathlib

open Set

lemma gronwallBound_le_linear_exp (δ K ε x : ℝ) :
    gronwallBound δ K ε x ≤ (|δ| + |ε| * |x|) * Real.exp (|K| * |x|) := by
  by_cases hK : K = 0
  · subst K
    simp [gronwallBound]
    apply add_le_add
    · exact le_abs_self δ
    · -- ε * x ≤ |ε| * |x|
      simpa [abs_mul, mul_assoc] using (le_abs_self (ε * x))
  · -- Main case: K ≠ 0
    have hExp : ∀ y : ℝ, |Real.exp y - 1| ≤ |y| * Real.exp |y| := by
      intro y
      by_cases hy : y = 0
      · subst y; simp
      · have hy' : y < 0 ∨ 0 < y := lt_or_gt_of_ne hy
        cases hy' with
        | inl hylt =>
            -- y < 0: apply MVT on [y, 0]
            have hab : y < 0 := hylt
            have hcont : ContinuousOn Real.exp (Icc y 0) := Real.continuous_exp.continuousOn
            have hderiv : ∀ z ∈ Ioo y 0, HasDerivAt Real.exp (Real.exp z) z := by
              intro z hz; simpa using (Real.hasDerivAt_exp z)
            rcases
                exists_hasDerivAt_eq_slope (f := Real.exp) (f' := fun z => Real.exp z)
                  hab hcont hderiv with
              ⟨c, hc, hcEq⟩
            -- Turn slope equality into `1 - exp y = (-y) * exp c`
            have h1 : 1 - Real.exp y = (-y) * Real.exp c := by
              -- From hcEq: exp c = (exp 0 - exp y) / (0 - y)
              have hy0 : y ≠ 0 := hy
              have h0y : (0 - y) ≠ 0 := by simpa using (sub_ne_zero.mpr (ne_comm.mp hy0))
              have hcEq' := hcEq
              -- Clear the denominator: (0 - y) * exp c = exp 0 - exp y
              field_simp [h0y] at hcEq'
              -- Finish by simplification
              have : Real.exp 0 - Real.exp y = Real.exp c * (0 - y) := hcEq'.symm
              -- `field_simp` may put the factor on the right, so use commutativity at the end.
              simpa [Real.exp_zero, sub_eq_add_neg, mul_comm, mul_left_comm, mul_assoc] using this
            -- Now bound |exp y - 1| by |y| * exp |y|
            have : |Real.exp y - 1| = |(-y) * Real.exp c| := by
              -- |exp y - 1| = |1 - exp y|
              -- and 1 - exp y = (-y) * exp c
              simp [abs_sub_comm, h1]
            -- use exp c ≤ exp |y|
            have hce : Real.exp c ≤ Real.exp |y| := by
              have hc0 : c < 0 := (Set.mem_Ioo.mp hc).2
              have hc0' : c ≤ 0 := le_of_lt hc0
              have h0 : (0 : ℝ) ≤ |y| := abs_nonneg y
              exact (Real.exp_le_exp.mpr hc0').trans (Real.exp_le_exp.mpr h0)
            calc
              |Real.exp y - 1| = |(-y) * Real.exp c| := this
              _ = |y| * Real.exp c := by
                simp [abs_mul, abs_neg]
              _ ≤ |y| * Real.exp |y| := by
                exact mul_le_mul_of_nonneg_left hce (abs_nonneg y)
        | inr hygt =>
            -- 0 < y: apply MVT on [0, y]
            have hab : (0 : ℝ) < y := hygt
            have hcont : ContinuousOn Real.exp (Icc 0 y) := Real.continuous_exp.continuousOn
            have hderiv : ∀ z ∈ Ioo 0 y, HasDerivAt Real.exp (Real.exp z) z := by
              intro z hz; simpa using (Real.hasDerivAt_exp z)
            rcases
                exists_hasDerivAt_eq_slope (f := Real.exp) (f' := fun z => Real.exp z)
                  hab hcont hderiv with
              ⟨c, hc, hcEq⟩
            have h1 : Real.exp y - 1 = y * Real.exp c := by
              have hy0 : y ≠ 0 := hy
              have hy0' : (y - 0) ≠ 0 := by simpa using sub_ne_zero.mpr hy0
              have hcEq' := hcEq
              -- Clear the denominator: (y - 0) * exp c = exp y - exp 0
              field_simp [hy0'] at hcEq'
              -- Simplify `y - 0` and `exp 0`
              have : Real.exp y - Real.exp 0 = Real.exp c * (y - 0) := hcEq'.symm
              simpa [Real.exp_zero, sub_eq_add_neg, mul_comm, mul_left_comm, mul_assoc] using this
            have hce : Real.exp c ≤ Real.exp |y| := by
              have hcy : c < y := (Set.mem_Ioo.mp hc).2
              have hcy' : c ≤ |y| := by
                -- since 0 < y, |y| = y
                simpa [abs_of_pos hygt] using (le_of_lt hcy)
              exact Real.exp_le_exp.mpr hcy'
            calc
              |Real.exp y - 1| = |y * Real.exp c| := by simp [h1]
              _ = |y| * Real.exp c := by
                simp [abs_mul]
              _ ≤ |y| * Real.exp |y| := by
                exact mul_le_mul_of_nonneg_left hce (abs_nonneg y)

    -- unfold gronwallBound in the `K ≠ 0` branch
    simp [gronwallBound, hK]
    -- Split into δ-part and ε-part, then bound each.
    have hδ :
        δ * Real.exp (K * x) ≤ |δ| * Real.exp (|K| * |x|) := by
      have h1 :
          δ * Real.exp (K * x) ≤ |δ| * Real.exp (K * x) := by
        exact
          mul_le_mul_of_nonneg_right (le_abs_self δ) (Real.exp_pos (K * x)).le
      have h2 : Real.exp (K * x) ≤ Real.exp (|K| * |x|) := by
        apply Real.exp_le_exp.mpr
        calc
          K * x ≤ |K * x| := le_abs_self (K * x)
          _ = |K| * |x| := by simp [abs_mul]
      have h3 :
          |δ| * Real.exp (K * x) ≤ |δ| * Real.exp (|K| * |x|) :=
        mul_le_mul_of_nonneg_left h2 (abs_nonneg δ)
      exact h1.trans h3

    have hε :
        ε / K * (Real.exp (K * x) - 1) ≤ |ε| * |x| * Real.exp (|K| * |x|) := by
      have h0 : ε / K * (Real.exp (K * x) - 1) ≤ |ε / K * (Real.exp (K * x) - 1)| :=
        le_abs_self _
      refine h0.trans ?_
      -- Bound the absolute value
      have hKabs : |K| ≠ 0 := abs_ne_zero.mpr hK
      have hExpKx :
          |Real.exp (K * x) - 1| ≤ |K * x| * Real.exp |K * x| :=
        hExp (K * x)
      calc
        |ε / K * (Real.exp (K * x) - 1)|
            = |ε| / |K| * |Real.exp (K * x) - 1| := by
                simp [abs_mul, abs_div]
        _ ≤ |ε| / |K| * (|K * x| * Real.exp |K * x|) := by
              gcongr
        _ = |ε| / |K| * ((|K| * |x|) * Real.exp (|K| * |x|)) := by
              simp [abs_mul, mul_assoc]
        _ = |ε| * |x| * Real.exp (|K| * |x|) := by
              -- cancel |K| in (|ε| / |K|) * (|K| * |x|)
              field_simp [hKabs]

    -- Finish by adding the bounds and rewriting RHS
    have := add_le_add hδ hε
    -- RHS is exactly `( |δ| + |ε|*|x|) * exp(...)`
    simpa [add_mul, mul_assoc] using this
