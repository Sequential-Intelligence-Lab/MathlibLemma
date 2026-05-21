import Mathlib

theorem taylorCoeffWithin_zero (f : ℝ → E) (s : Set ℝ) (x₀ : ℝ) :
    taylorCoeffWithin f 0 s x₀ = f x₀ := by
  sorry

theorem taylorCoeffWithin_succ (f : ℝ → E) (n : ℕ) (s : Set ℝ) (x₀ : ℝ) :
    taylorCoeffWithin f (n + 1) s x₀ =
      ((n + 1 : ℝ)⁻¹) • derivWithin (iteratedDerivWithin n f s) s x₀ := by
  sorry

theorem taylorCoeffWithin_const (c : E) (k : ℕ) (s : Set ℝ) (x₀ : ℝ) :
    taylorCoeffWithin (fun _ => c) k s x₀ =
      if k = 0 then c else 0 := by
  sorry

theorem taylorCoeffWithin_add (f g : ℝ → E) (k : ℕ) (s : Set ℝ) (x₀ : ℝ) :
    taylorCoeffWithin (fun x => f x + g x) k s x₀ =
      taylorCoeffWithin f k s x₀ + taylorCoeffWithin g k s x₀ := by
  sorry

theorem taylorCoeffWithin_smul (c : ℝ) (f : ℝ → E) (k : ℕ) (s : Set ℝ) (x₀ : ℝ) :
    taylorCoeffWithin (fun x => c • f x) k s x₀ =
      c • taylorCoeffWithin f k s x₀ := by
  sorry

theorem taylorCoeffWithin_neg (f : ℝ → E) (k : ℕ) (s : Set ℝ) (x₀ : ℝ) :
    taylorCoeffWithin (fun x => - f x) k s x₀ =
      - taylorCoeffWithin f k s x₀ := by
  sorry

theorem taylorCoeffWithin_sub (f g : ℝ → E) (k : ℕ) (s : Set ℝ) (x₀ : ℝ) :
    taylorCoeffWithin (fun x => f x - g x) k s x₀ =
      taylorCoeffWithin f k s x₀ - taylorCoeffWithin g k s x₀ := by
  sorry

theorem taylorCoeffWithin_eq_iteratedDerivWithin (f : ℝ → E) (k : ℕ) (s : Set ℝ) (x₀ : ℝ) :
    (k ! : ℝ) • taylorCoeffWithin f k s x₀ =
      iteratedDerivWithin k f s x₀ := by
  sorry

theorem taylorCoeffWithin_uniqueDiffOn
    (f : ℝ → E) (k : ℕ) {s : Set ℝ} {x₀ : ℝ}
    (hs : UniqueDiffOn ℝ s) (hx₀ : x₀ ∈ s) :
    taylorCoeffWithin f k s x₀ =
      (k ! : ℝ)⁻¹ • iteratedDerivWithin k f s x₀ := by
  sorry

theorem taylorWithin_const (c : E) (n : ℕ) (s : Set ℝ) (x₀ : ℝ) :
    taylorWithin (fun _ => c) n s x₀ = PolynomialModule.single ℝ 0 c := by
  sorry

theorem taylorWithin_add (f g : ℝ → E) (n : ℕ) (s : Set ℝ) (x₀ : ℝ) :
    taylorWithin (fun x => f x + g x) n s x₀ =
      taylorWithin f n s x₀ + taylorWithin g n s x₀ := by
  sorry

theorem taylorWithin_smul (c : ℝ) (f : ℝ → E) (n : ℕ) (s : Set ℝ) (x₀ : ℝ) :
    taylorWithin (fun x => c • f x) n s x₀ =
      PolynomialModule.mapRange (fun e => c • e) (taylorWithin f n s x₀) := by
  sorry

theorem taylorWithin_neg (f : ℝ → E) (n : ℕ) (s : Set ℝ) (x₀ : ℝ) :
    taylorWithin (fun x => -f x) n s x₀ =
      - taylorWithin f n s x₀ := by
  sorry

theorem taylorWithin_sub (f g : ℝ → E) (n : ℕ) (s : Set ℝ) (x₀ : ℝ) :
    taylorWithin (fun x => f x - g x) n s x₀ =
      taylorWithin f n s x₀ - taylorWithin g n s x₀ := by
  sorry

theorem taylorWithinEval_add (f g : ℝ → E) (n : ℕ) (s : Set ℝ) (x₀ x : ℝ) :
    taylorWithinEval (fun y => f y + g y) n s x₀ x =
      taylorWithinEval f n s x₀ x + taylorWithinEval g n s x₀ x := by
  sorry

theorem taylorWithinEval_sub (f g : ℝ → E) (n : ℕ) (s : Set ℝ) (x₀ x : ℝ) :
    taylorWithinEval (fun y => f y - g y) n s x₀ x =
      taylorWithinEval f n s x₀ x - taylorWithinEval g n s x₀ x := by
  sorry

theorem taylorWithinEval_neg (f : ℝ → E) (n : ℕ) (s : Set ℝ) (x₀ x : ℝ) :
    taylorWithinEval (fun y => -f y) n s x₀ x =
      - taylorWithinEval f n s x₀ x := by
  sorry

theorem taylorWithinEval_smul (c : ℝ) (f : ℝ → E) (n : ℕ) (s : Set ℝ) (x₀ x : ℝ) :
    taylorWithinEval (fun y => c • f y) n s x₀ x =
      c • taylorWithinEval f n s x₀ x := by
  sorry

theorem taylorWithinEval_eq_sum (f : ℝ → E) (n : ℕ) (s : Set ℝ) (x₀ x : ℝ) :
    taylorWithinEval f n s x₀ x =
      ∑ k in Finset.range (n + 1),
        ((k ! : ℝ)⁻¹ * (x - x₀) ^ k) • iteratedDerivWithin k f s x₀ := by
  sorry

theorem taylorWithinEval_eq_taylor_within_apply (f : ℝ → E) (n : ℕ)
    (s : Set ℝ) (x₀ x : ℝ) :
    taylorWithinEval f n s x₀ x =
      taylor_within_apply f n s x₀ x := by
  sorry

theorem taylorWithinEval_zero (f : ℝ → E) (s : Set ℝ) (x₀ : ℝ) :
    taylorWithinEval f 0 s x₀ x₀ = f x₀ := by
  sorry

theorem taylorWithinEval_eq_f_at_center
    (f : ℝ → E) (n : ℕ) (s : Set ℝ) (x₀ : ℝ) :
    taylorWithinEval f n s x₀ x₀ = f x₀ := by
  sorry

theorem taylorWithinEval_succ_center (f : ℝ → E) (n : ℕ) (s : Set ℝ) (x₀ : ℝ) :
    taylorWithinEval f (n + 1) s x₀ x₀ = f x₀ := by
  sorry

theorem taylorWithinEval_eq_f_of_order_le
    (f : ℝ → E) {n : ℕ} (s : Set ℝ) (x₀ x : ℝ)
    (h : x = x₀) :
    taylorWithinEval f n s x₀ x = f x₀ := by
  sorry

theorem taylorWithinEval_eq_f_of_zero_le_order
    (f : ℝ → E) (s : Set ℝ) (x₀ x : ℝ) :
    taylorWithinEval f 0 s x₀ x = f x₀ := by
  sorry

theorem taylorWithinEval_eq_taylorWithin_eval
    (f : ℝ → E) (n : ℕ) (s : Set ℝ) (x₀ x : ℝ) :
    taylorWithinEval f n s x₀ x =
      PolynomialModule.eval x (taylorWithin f n s x₀) := by
  sorry

theorem taylorWithinEval_polynomialLike
    (f : ℝ → E) (n : ℕ) (s : Set ℝ) (x₀ x : ℝ) :
    taylorWithinEval f n s x₀ x =
      ∑ k in Finset.range (n + 1),
        (Polynomial.eval x (Polynomial.X - Polynomial.C x₀) ^ k) •
          taylorCoeffWithin f k s x₀ := by
  sorry

theorem taylorWithinEval_continuousAt
    {f : ℝ → E} {n : ℕ} {s : Set ℝ} {x₀ x : ℝ}
    (hs : UniqueDiffOn ℝ s)
    (hf : ContDiffOn ℝ n f s)
    (hx₀ : x₀ ∈ s) :
    ContinuousAt (fun t => taylorWithinEval f n s t x) x₀ := by
  sorry

theorem taylorWithinEval_continuous
    {f : ℝ → E} {n : ℕ} {s : Set ℝ}
    (hs : UniqueDiffOn ℝ s) (hf : ContDiffOn ℝ n f s) :
    Continuous (fun t => taylorWithinEval f n s t) := by
  sorry

theorem taylorWithinEval_differentiableAt_succ
    {f : ℝ → E} {s : Set ℝ} {x₀ x : ℝ} (n : ℕ) :
    DifferentiableAt ℝ (taylorWithinEval f (n + 1) s x₀) x := by
  sorry

theorem taylorWithinEval_differentiableWithinAt_succ
    {f : ℝ → E} {s : Set ℝ} {x₀ x : ℝ} (n : ℕ) :
    DifferentiableWithinAt ℝ (taylorWithinEval f (n + 1) s x₀) s x := by
  sorry

theorem taylorWithinEval_hasDerivAt_center_succ
    {f : ℝ → E} {s : Set ℝ} {x₀ : ℝ} (n : ℕ) :
    HasDerivAt (taylorWithinEval f (n + 1) s x₀)
      (iteratedDerivWithin (n + 1) f s x₀) x₀ := by
  sorry

theorem taylorWithinEval_hasDerivAt_center
    {f : ℝ → E} {s : Set ℝ} {x₀ : ℝ} (n : ℕ) :
    HasDerivAt (fun x => taylorWithinEval f n s x x)
      (iteratedDerivWithin (n + 1) f s x₀) x₀ := by
  sorry

theorem taylorWithinEval_succ_iteratedDeriv
    {f : ℝ → E} {s : Set ℝ} {x₀ x : ℝ} (n : ℕ) :
    deriv (taylorWithinEval f (n + 1) s x₀) x =
      taylorWithinEval (derivWithin f s) n s x₀ x := by
  sorry

theorem taylor_isLittleO_at
    {f : ℝ → E} {x₀ : ℝ} {n : ℕ}
    (hf : ContDiff ℝ n f) :
    (fun x => f x - taylorWithinEval f n univ x₀ x)
      =o[𝓝 x₀] fun x => (x - x₀) ^ n := by
  sorry

theorem taylor_tendsto_at
    {f : ℝ → E} {x₀ : ℝ} {n : ℕ}
    (hf : ContDiff ℝ n f) :
    Filter.Tendsto
      (fun x => ((x - x₀) ^ n)⁻¹ • (f x - taylorWithinEval f n univ x₀ x))
      (𝓝 x₀) (𝓝 0) := by
  sorry

theorem Real.taylor_isLittleO_at
    {f : ℝ → ℝ} {x₀ : ℝ} {n : ℕ}
    (hf : ContDiff ℝ n f) :
    (fun x => f x - taylorWithinEval f n univ x₀ x)
      =o[𝓝 x₀] fun x => (x - x₀) ^ n := by
  sorry

theorem Real.taylor_tendsto_at'
    {f : ℝ → ℝ} {x₀ : ℝ} {n : ℕ}
    (hf : ContDiff ℝ n f) :
    Filter.Tendsto
      (fun x => (f x - taylorWithinEval f n univ x₀ x) / (x - x₀) ^ n)
      (𝓝 x₀) (𝓝 0) := by
  sorry

theorem taylorWithinEval_mono_set
    (f : ℝ → E) (n : ℕ) {s t : Set ℝ} (hst : s ⊆ t) (x₀ x : ℝ)
    (hUnique : UniqueDiffOn ℝ t)
    (hf : ContDiffOn ℝ n f t)
    (hx₀ : x₀ ∈ s) :
    taylorWithinEval f n s x₀ x = taylorWithinEval f n t x₀ x := by
  sorry

theorem taylorCoeffWithin_mono_set
    (f : ℝ → E) (k : ℕ) {s t : Set ℝ} (hst : s ⊆ t) (x₀ : ℝ)
    (hUnique : UniqueDiffOn ℝ t)
    (hf : ContDiffOn ℝ k f t)
    (hx₀ : x₀ ∈ s) :
    taylorCoeffWithin f k s x₀ = taylorCoeffWithin f k t x₀ := by
  sorry

theorem taylor_isLittleO_univ
    {f : ℝ → E} {x₀ : ℝ} {n : ℕ}
    (hf : ContDiff ℝ n f) :
    (fun x => f x - taylorWithinEval f n univ x₀ x)
      =o[𝓝 x₀] fun x => (x - x₀) ^ n := by
  sorry

theorem taylor_tendsto_univ
    {f : ℝ → E} {x₀ : ℝ} {n : ℕ}
    (hf : ContDiff ℝ n f) :
    Filter.Tendsto
      (fun x => ((x - x₀) ^ n)⁻¹ • (f x - taylorWithinEval f n univ x₀ x))
      (𝓝 x₀) (𝓝 0) := by
  sorry

theorem taylorWithinEval_zero_at_center
    (f : ℝ → E) (s : Set ℝ) (x₀ : ℝ) :
    taylorWithinEval f 0 s x₀ x₀ = f x₀ := by
  sorry

theorem taylorWithinEval_first_order
    (f : ℝ → E) (s : Set ℝ) (x₀ x : ℝ) :
    taylorWithinEval f 1 s x₀ x =
      f x₀ + (x - x₀) • derivWithin f s x₀ := by
  sorry

theorem taylorWithinEval_second_order
    (f : ℝ → E) (s : Set ℝ) (x₀ x : ℝ) :
    taylorWithinEval f 2 s x₀ x =
      f x₀ + (x - x₀) • derivWithin f s x₀ +
        ((2 : ℝ)⁻¹ * (x - x₀) ^ 2) • iteratedDerivWithin 2 f s x₀ := by
  sorry

theorem taylorWithinEval_polynomial_like_two
    (f : ℝ → E) (s : Set ℝ) (x₀ : ℝ) :
    taylorWithin f 2 s x₀ =
      PolynomialModule.comp (Polynomial.X - Polynomial.C x₀)
        (PolynomialModule.single ℝ 0 (taylorCoeffWithin f 0 s x₀) +
         PolynomialModule.single ℝ 1 (taylorCoeffWithin f 1 s x₀) +
         PolynomialModule.single ℝ 2 (taylorCoeffWithin f 2 s x₀)) := by
  sorry

theorem taylorCoeffWithin_iteratedDeriv_zero
    (f : ℝ → E) (s : Set ℝ) (x₀ : ℝ) :
    taylorCoeffWithin f 0 s x₀ = iteratedDerivWithin 0 f s x₀ := by
  sorry

theorem taylorCoeffWithin_iteratedDeriv_succ
    (f : ℝ → E) (s : Set ℝ) (x₀ : ℝ) (n : ℕ) :
    (n.succ ! : ℝ) • taylorCoeffWithin f (n + 1) s x₀ =
      iteratedDerivWithin (n + 1) f s x₀ := by
  sorry

theorem taylorWithinEval_eq_f_plus_remainder
    (f : ℝ → E) (n : ℕ) (s : Set ℝ) (x₀ x : ℝ) :
    f x = taylorWithinEval f n s x₀ x +
      (f x - taylorWithinEval f n s x₀ x) := by
  sorry

theorem taylorWithinEval_eq_f_minus_remainder
    (f : ℝ → E) (n : ℕ) (s : Set ℝ) (x₀ x : ℝ) :
    taylorWithinEval f n s x₀ x =
      f x - (f x - taylorWithinEval f n s x₀ x) := by
  sorry

theorem taylor_isLittleO_remainder
    {f : ℝ → E} {x₀ : ℝ} {n : ℕ} {s : Set ℝ}
    (hs : Convex ℝ s) (hx₀ : x₀ ∈ s) (hf : ContDiffOn ℝ n f s) :
    (fun x => f x - taylorWithinEval f n s x₀ x)
      =o[𝓝[s] x₀] fun x => (x - x₀) ^ n := by
  sorry

theorem taylor_isLittleO_of_subset
    {f : ℝ → E} {x₀ : ℝ} {n : ℕ} {s t : Set ℝ}
    (hst : s ⊆ t) (hs : Convex ℝ t) (hx₀ : x₀ ∈ s)
    (hf : ContDiffOn ℝ n f t) :
    (fun x => f x - taylorWithinEval f n t x₀ x)
      =o[𝓝[s] x₀] fun x => (x - x₀) ^ n := by
  sorry

theorem taylor_tendsto_remainder_norm
    {f : ℝ → E} {x₀ : ℝ} {n : ℕ} {s : Set ℝ}
    (hs : Convex ℝ s) (hx₀ : x₀ ∈ s) (hf : ContDiffOn ℝ n f s) :
    Filter.Tendsto
      (fun x => ‖(x - x₀) ^ n‖⁻¹ * ‖f x - taylorWithinEval f n s x₀ x‖)
      (𝓝[s] x₀) (𝓝 0) := by
  sorry

theorem Real.taylor_mean_remainder_symm
    {f : ℝ → ℝ} {x x₀ : ℝ} {n : ℕ} (hx : x < x₀)
    (hf : ContDiffOn ℝ n f (Icc x x₀))
    (hf' : DifferentiableOn ℝ (iteratedDerivWithin n f (Icc x x₀)) (Ioo x x₀)) :
    ∃ x' ∈ Ioo x x₀, f x₀ - taylorWithinEval f n (Icc x x₀) x x₀ =
      iteratedDerivWithin (n + 1) f (Icc x x₀) x' * (x₀ - x) ^ (n + 1) / (n + 1)! := by
  sorry

theorem taylor_mean_remainder_lagrange_abs
    {f : ℝ → ℝ} {x x₀ : ℝ} {n : ℕ} (hx : x₀ < x)
    (hf : ContDiffOn ℝ (n + 1) f (Icc x₀ x)) :
    ∃ x' ∈ Ioo x₀ x,
      |f x - taylorWithinEval f n (Icc x₀ x) x₀ x|
        = |iteratedDeriv (n + 1) f x'| * |x - x₀| ^ (n + 1) / (n + 1)! := by
  sorry

theorem taylor_mean_remainder_bound_abs
    {f : ℝ → ℝ} {a b C x : ℝ} {n : ℕ} (hab : a ≤ b)
    (hf : ContDiffOn ℝ (n + 1) f (Icc a b)) (hx : x ∈ Icc a b)
    (hC : ∀ y ∈ Icc a b, |iteratedDerivWithin (n + 1) f (Icc a b) y| ≤ C) :
    |f x - taylorWithinEval f n (Icc a b) a x|
      ≤ C * |x - a| ^ (n + 1) / n ! := by
  sorry

theorem taylor_mean_remainder_bound_symm
    {f : ℝ → E} {a b C x : ℝ} {n : ℕ} (hab : b ≤ a)
    (hf : ContDiffOn ℝ (n + 1) f (Icc b a)) (hx : x ∈ Icc b a)
    (hC : ∀ y ∈ Icc b a, ‖iteratedDerivWithin (n + 1) f (Icc b a) y‖ ≤ C) :
    ‖f x - taylorWithinEval f n (Icc b a) b x‖
      ≤ C * (a - x) ^ (n + 1) / n ! := by
  sorry

theorem exists_taylor_mean_remainder_bound_univ
    {f : ℝ → E} {a : ℝ} {n : ℕ}
    (hf : ContDiffOn ℝ (n + 1) f (Set.Icc a (a + 1))) :
    ∃ C, ∀ x ∈ Icc a (a + 1),
      ‖f x - taylorWithinEval f n (Icc a (a + 1)) a x‖
        ≤ C * (x - a) ^ (n + 1) := by
  sorry

theorem taylorWithinEval_eq_polynomial_iff
    {f : ℝ → E} {n : ℕ} {s : Set ℝ} {x₀ : ℝ}
    (p : PolynomialModule ℝ E) :
    (∀ x ∈ s, taylorWithinEval f n s x₀ x = PolynomialModule.eval x p) ↔
      ∀ k ≤ n, taylorCoeffWithin f k s x₀ = p.coeff k := by
  sorry

theorem taylorCoeffWithin_succ_norm_bound
    {f : ℝ → E} {n : ℕ} {s : Set ℝ} {x₀ : ℝ}
    (hf : ContDiffOn ℝ (n + 1) f s)
    (hs : UniqueDiffOn ℝ s) (hx₀ : x₀ ∈ s) :
    ‖taylorCoeffWithin f (n + 1) s x₀‖
      ≤ (n.succ ! : ℝ)⁻¹ *
        ‖iteratedDerivWithin (n + 1) f s x₀‖ := by
  sorry

theorem taylorWithinEval_linear
    (f : ℝ → E) (s : Set ℝ) (x₀ x : ℝ)
    (hlin : ∀ x, f x = f x₀ + (x - x₀) • derivWithin f s x₀) :
    taylorWithinEval f 1 s x₀ x = f x := by
  sorry

theorem taylorWithinEval_quadratic
    (f : ℝ → E) (s : Set ℝ) (x₀ x : ℝ)
    (hquad :
      f x = f x₀ + (x - x₀) • derivWithin f s x₀ +
        ((2 : ℝ)⁻¹ * (x - x₀) ^ 2) • iteratedDerivWithin 2 f s x₀) :
    taylorWithinEval f 2 s x₀ x = f x := by
  sorry

theorem taylorWithinEval_poly_exact
    (p : PolynomialModule ℝ E) (n : ℕ) (x₀ x : ℝ) :
    taylorWithinEval (PolynomialModule.eval · p) n univ x₀ x =
      PolynomialModule.eval x p := by
  sorry

theorem taylor_isLittleO_polynomial
    (p : PolynomialModule ℝ E) (n : ℕ) (x₀ : ℝ)
    (hp : (PolynomialModule.degree p).get ≤ n) :
    (fun x => PolynomialModule.eval x p
              - taylorWithinEval (PolynomialModule.eval · p) n univ x₀ x)
      =o[𝓝 x₀] fun x => (x - x₀) ^ n := by
  sorry

theorem taylorCoeffWithin_zero_iff_flat
    {f : ℝ → E} {s : Set ℝ} {x₀ : ℝ}
    (hf : ContDiffOn ℝ ∞ f s) :
    (∀ k : ℕ, taylorCoeffWithin f k s x₀ = 0) ↔
      ∀ n, iteratedDerivWithin n f s x₀ = 0 := by
  sorry

theorem taylorWithinEval_flat_zero
    {f : ℝ → E} {s : Set ℝ} {x₀ : ℝ}
    (hf : ContDiffOn ℝ ∞ f s)
    (hflat : ∀ n, iteratedDerivWithin n f s x₀ = 0) :
    ∀ n x, taylorWithinEval f n s x₀ x = 0 := by
  sorry

theorem taylorWithinEval_eq_f_of_all_deriv_zero
    {f : ℝ → E} {s : Set ℝ} {x₀ : ℝ}
    (hf : ContDiffOn ℝ ∞ f s)
    (hflat : ∀ n, iteratedDerivWithin n f s x₀ = 0) :
    ∀ x ∈ s, f x = f x₀ := by
  sorry

theorem taylorCoeffWithin_real_mul
    (f g : ℝ → ℝ) (k : ℕ) (s : Set ℝ) (x₀ : ℝ) :
    taylorCoeffWithin (fun x => f x * g x) k s x₀ =
      ∑ i in Finset.range (k + 1),
        ((Nat.choose k i : ℝ) *
          taylorCoeffWithin f i s x₀ *
          taylorCoeffWithin g (k - i) s x₀) := by
  sorry

theorem taylorWithinEval_real_mul
    (f g : ℝ → ℝ) (n : ℕ) (s : Set ℝ) (x₀ x : ℝ) :
    taylorWithinEval (fun y => f y * g y) n s x₀ x =
      ∑ k in Finset.range (n + 1),
        ((x - x₀) ^ k *
          ∑ i in Finset.range (k + 1),
            (Nat.choose k i : ℝ) *
              taylorCoeffWithin f i s x₀ *
              taylorCoeffWithin g (k - i) s x₀) := by
  sorry

theorem taylorCoeffWithin_comp
    (f : ℝ → ℝ) (g : ℝ → E) (k : ℕ) (s : Set ℝ) (x₀ : ℝ)
    (hf : ContDiffOn ℝ k f s)
    (hg : ContDiffOn ℝ k g (f '' s)) :
    taylorCoeffWithin (fun x => g (f x)) k s x₀ =
      ∑ p in Finset.antidiagonal k,
        ?m_1 := by
  sorry

theorem taylorWithinEval_comp
    (f : ℝ → ℝ) (g : ℝ → E) (n : ℕ) (s : Set ℝ) (x₀ x : ℝ)
    (hf : ContDiffOn ℝ n f s)
    (hg : ContDiffOn ℝ n g (f '' s)) :
    taylorWithinEval (fun y => g (f y)) n s x₀ x =
      ∑ k in Finset.range (n + 1),
        ((x - x₀) ^ k *
          ∑ p in Finset.antidiagonal k, ?m_2) := by
  sorry

theorem Real.taylor_mean_remainder_cauchy_abs
    {f : ℝ → ℝ} {x x₀ : ℝ} {n : ℕ} (hx : x₀ < x)
    (hf : ContDiffOn ℝ n f (Icc x₀ x))
    (hf' : DifferentiableOn ℝ (iteratedDerivWithin n f (Icc x₀ x)) (Ioo x₀ x)) :
    ∃ x' ∈ Ioo x₀ x,
      |f x - taylorWithinEval f n (Icc x₀ x) x₀ x|
        = |iteratedDerivWithin (n + 1) f (Icc x₀ x) x'|
          * |x - x'| ^ n / n ! * |x - x₀| := by
  sorry

theorem taylorWithinEval_eq_f_of_polynomial
    (p : PolynomialModule ℝ E) (x₀ : ℝ) :
    ∃ n, ∀ x, taylorWithinEval (PolynomialModule.eval · p) n univ x₀ x =
      PolynomialModule.eval x p := by
  sorry

theorem taylorWithinEval_iteratedDeriv_at_center
    (f : ℝ → E) (s : Set ℝ) (x₀ : ℝ) (n : ℕ) :
    iteratedDerivWithin n (fun x => taylorWithinEval f n s x₀ x) s x₀ =
      iteratedDerivWithin n f s x₀ := by
  sorry

theorem iteratedDerivWithin_taylorWithinEval_zero
    (f : ℝ → E) (s : Set ℝ) (x₀ : ℝ) :
    iteratedDerivWithin 0 (fun x => taylorWithinEval f 0 s x₀ x) s x₀ = f x₀ := by
  sorry

theorem iteratedDerivWithin_taylorWithinEval_succ_zero
    (f : ℝ → E) (s : Set ℝ) (x₀ : ℝ) (n : ℕ) :
    iteratedDerivWithin (n + 1) (fun x => taylorWithinEval f n s x₀ x) s x₀ = 0 := by
  sorry

theorem taylorWithinEval_iteratedDeriv_within
    (f : ℝ → E) (s : Set ℝ) (x₀ x : ℝ) (n k : ℕ) (hkn : k ≤ n) :
    iteratedDerivWithin k (fun y => taylorWithinEval f n s x₀ y) s x =
      taylorWithinEval (iteratedDerivWithin k f s) (n - k) s x₀ x := by
  sorry

theorem taylor_isLittleO_pow_succ
    {f : ℝ → E} {x₀ : ℝ} {n : ℕ}
    (hf : ContDiff ℝ (n + 1) f) :
    (fun x => f x - taylorWithinEval f n univ x₀ x)
      =o[𝓝 x₀] fun x => (x - x₀) ^ (n + 1) := by
  sorry

theorem taylorWithinEval_eventually_eq_f
    {f : ℝ → E} {s : Set ℝ} {x₀ : ℝ} {n : ℕ}
    (hf : ContDiffOn ℝ n f s) (hs : IsOpen s) :
    ∀ᶠ x in 𝓝[s] x₀,
      taylorWithinEval f n s x₀ x = f x := by
  sorry

theorem taylorWithinEval_eq_f_of_analytic
    {f : ℝ → E} {s : Set ℝ} {x₀ : ℝ}
    (h : AnalyticOn ℝ f s) :
    ∀ᶠ x in 𝓝[s] x₀, ∀ n, taylorWithinEval f n s x₀ x → f x := by
  sorry
