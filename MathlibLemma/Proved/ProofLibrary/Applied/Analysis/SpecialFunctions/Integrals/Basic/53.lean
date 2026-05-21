import Mathlib

lemma intervalIntegrable_max (a b : ℝ) (f g : ℝ → ℝ)
    (hf : IntervalIntegrable f volume a b)
    (hg : IntervalIntegrable g volume a b) :
    IntervalIntegrable (fun x => max (f x) (g x)) volume a b := by
  -- Auxiliary lemma: real max identity
  have real_max_eq_formula :
      ∀ x y : ℝ, max x y = (x + y + |x - y|) / 2 := by
    intro x y
    classical
    by_cases hxy : x ≤ y
    · -- Case x ≤ y
      have hxmy_nonpos : x - y ≤ 0 := sub_nonpos.mpr hxy
      have h_abs' : |x - y| = -(x - y) := abs_of_nonpos hxmy_nonpos
      have h_abs : |x - y| = y - x := by
        -- -(x - y) = y - x
        simpa [sub_eq_add_neg, add_comm, add_left_comm, add_assoc] using h_abs'
      have h_max : max x y = y := max_eq_right hxy
      have h' : x + y + |x - y| = 2 * y := by
        calc
          x + y + |x - y|
              = x + y + (y - x) := by simpa [h_abs]
          _ = 2 * y := by ring
      have h_div : (x + y + |x - y|) / 2 = y := by
        have := congrArg (fun t => t / 2) h'
        simpa [two_mul] using this
      simpa [h_max, h_div]
    · -- Case ¬ x ≤ y, so y ≤ x
      have hxy' : y ≤ x := le_of_lt (lt_of_not_ge hxy)
      have hxmy_nonneg : 0 ≤ x - y := sub_nonneg.mpr hxy'
      have h_abs : |x - y| = x - y := by
        simpa using abs_of_nonneg hxmy_nonneg
      have h_max : max x y = x := max_eq_left hxy'
      have h' : x + y + |x - y| = 2 * x := by
        calc
          x + y + |x - y|
              = x + y + (x - y) := by simpa [h_abs]
          _ = 2 * x := by ring
      have h_div : (x + y + |x - y|) / 2 = x := by
        have := congrArg (fun t => t / 2) h'
        simpa [two_mul] using this
      simpa [h_max, h_div]

  -- Pointwise identity for functions
  have h_eq :
      (fun x => max (f x) (g x))
        = fun x => (f x + g x + |f x - g x|) / 2 := by
    funext x
    exact real_max_eq_formula (f x) (g x)

  -- Build interval integrability via closure properties
  have h_add_fg : IntervalIntegrable (fun x => f x + g x) volume a b :=
    hf.add hg
  have h_sub_fg : IntervalIntegrable (fun x => f x - g x) volume a b :=
    hf.sub hg
  have h_abs_sub_fg : IntervalIntegrable (fun x => |f x - g x|) volume a b :=
    h_sub_fg.abs
  have h_sum :
      IntervalIntegrable (fun x => f x + g x + |f x - g x|) volume a b :=
    h_add_fg.add h_abs_sub_fg
  have h_mul :
      IntervalIntegrable (fun x => (f x + g x + |f x - g x|) * (1 / 2 : ℝ))
        volume a b :=
    h_sum.mul_const (1 / 2 : ℝ)

  -- Rewrite multiplication by 1/2 as division by 2 and use the pointwise identity
  have h_final :
      IntervalIntegrable (fun x => (f x + g x + |f x - g x|) / 2) volume a b := by
    simpa [div_eq_mul_inv, one_div, mul_comm, mul_left_comm, mul_assoc] using h_mul

  -- Conclude using the pointwise equality
  simpa [h_eq] using h_final
