import Mathlib.NumberTheory.ZetaValues
import Mathlib

open scoped Classical
open Function MeasureTheory intervalIntegral

@[continuity, fun_prop]
theorem continuous_bernoulliFun (k : ℕ) : Continuous (bernoulliFun k) :=
by
  have h_aeval : bernoulliFun k = fun x : ℝ => Polynomial.aeval x (Polynomial.bernoulli k) := by
    funext x
    simp [bernoulliFun]
  simpa [h_aeval] using
    (Polynomial.continuous_aeval (R := ℚ) (A := ℝ) (p := Polynomial.bernoulli k))

/-- This lemma does not hold true for general a and b
(bernoulliFun is not a periodic function). -/
lemma bernoulliFun_integral_Icc (k : ℕ) (a b : ℝ) (h : b - a = 1) (hk : k ≠ 0) :
    ∫ x in a..b, bernoulliFun k (x - a) = 0 := by
  have hb' : b + (-a) = 1 := by
    simpa [sub_eq_add_neg, add_assoc] using h
  calc
    (∫ x in a..b, bernoulliFun k (x - a))
        = ∫ x in a + (-a)..b + (-a), bernoulliFun k x := by
            simpa [sub_eq_add_neg] using
              (intervalIntegral.integral_comp_add_right (f := bernoulliFun k)
                (a := a) (b := b) (-a))
    _ = ∫ x : ℝ in 0..1, bernoulliFun k x := by
          simp [hb']
    _ = 0 := integral_bernoulliFun_eq_zero hk
