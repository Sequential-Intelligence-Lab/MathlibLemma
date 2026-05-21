import Mathlib

lemma gronwallBound_nonneg {δ K ε x : ℝ} (hδ : 0 ≤ δ) (hε : 0 ≤ ε) (hKx : 0 ≤ K * x) :
    0 ≤ gronwallBound δ K ε x := by
  sorry

lemma gronwallBound_mono_in_δ {δ₁ δ₂ K ε x : ℝ} (h : δ₁ ≤ δ₂) :
    gronwallBound δ₁ K ε x ≤ gronwallBound δ₂ K ε x := by
  sorry

lemma gronwallBound_mono_in_ε {δ K ε₁ ε₂ x : ℝ} (h : ε₁ ≤ ε₂) :
    gronwallBound δ K ε₁ x ≤ gronwallBound δ K ε₂ x := by
  sorry

lemma gronwallBound_mono_in_x_of_nonnegK {δ K ε x₁ x₂ : ℝ} (hK : 0 ≤ K) (hx : x₁ ≤ x₂)
    (hδ : 0 ≤ δ) (hε : 0 ≤ ε) :
    gronwallBound δ K ε x₁ ≤ gronwallBound δ K ε x₂ := by
  sorry

lemma gronwallBound_le_of_le_δ {δ δ' K ε x : ℝ} (h : δ ≤ δ') :
    gronwallBound δ K ε x ≤ gronwallBound δ' K ε x := by
  sorry

lemma gronwallBound_le_of_le_ε {δ K ε ε' x : ℝ} (h : ε ≤ ε') :
    gronwallBound δ K ε x ≤ gronwallBound δ K ε' x := by
  sorry

lemma gronwallBound_le_of_le_abs_δ {δ K ε x : ℝ} :
    gronwallBound δ K ε x ≤ gronwallBound (|δ|) K ε x := by
  sorry

lemma gronwallBound_le_of_nonneg_δ {δ K ε x : ℝ} (hδ : 0 ≤ δ) :
    gronwallBound δ K ε x ≤ gronwallBound (max δ 0) K ε x := by
  sorry

lemma gronwallBound_le_add_linear (δ K ε x : ℝ) :
    gronwallBound δ K ε x ≤ |δ| * exp (|K| * |x|) + |ε| * |x| * exp (|K| * |x|) := by
  sorry

lemma gronwallBound_eq_δ_add_εx_iff {δ K ε : ℝ} :
    (∀ x, gronwallBound δ K ε x = δ + ε * x) ↔ K = 0 := by
  sorry

lemma gronwallBound_eq_exp_formula_iff {δ K ε : ℝ} :
    (∀ x, gronwallBound δ K ε x =
      δ * exp (K * x) + ε / K * (exp (K * x) - 1)) ↔ K ≠ 0 := by
  sorry

lemma gronwallBound_add_δ {δ₁ δ₂ K ε x : ℝ} :
    gronwallBound (δ₁ + δ₂) K ε x ≤ gronwallBound δ₁ K ε x + gronwallBound δ₂ K ε x := by
  sorry

lemma gronwallBound_add_ε {δ K ε₁ ε₂ x : ℝ} :
    gronwallBound δ K (ε₁ + ε₂) x ≤
      gronwallBound δ K ε₁ x + gronwallBound 0 K ε₂ x := by
  sorry

lemma gronwallBound_zero_x {δ K ε : ℝ} :
    gronwallBound δ K ε 0 = δ := by
  simpa using gronwallBound_x0 δ K ε

lemma gronwallBound_comp_add (δ K ε a x : ℝ) :
    gronwallBound δ K ε (x + a) =
      if K = 0 then δ + ε * (x + a)
      else δ * exp (K * (x + a)) + ε / K * (exp (K * (x + a)) - 1) := by
  unfold gronwallBound; split_ifs <;> simp [*]

lemma gronwallBound_shift (δ K ε a x : ℝ) :
    gronwallBound δ K ε (x - a) =
      if K = 0 then δ + ε * (x - a)
      else δ * exp (K * (x - a)) + ε / K * (exp (K * (x - a)) - 1) := by
  unfold gronwallBound; split_ifs <;> simp [*]

lemma gronwallBound_zero_δ_iff {K ε x : ℝ} :
    gronwallBound 0 K ε x = 0 ↔ ε = 0 ∨ x = 0 ∨ K ≠ 0 ∧ exp (K * x) = 1 := by
  sorry

lemma gronwallBound_continuous_x (δ K ε : ℝ) :
    Continuous (fun x => gronwallBound δ K ε x) := by
  sorry

lemma gronwallBound_lipschitz_x (δ K ε : ℝ) (hK : 0 ≤ K) (hε : 0 ≤ ε) :
    ∀ R > 0, ∃ L, 0 ≤ L ∧ ∀ x y ∈ Icc (-R) R,
      |gronwallBound δ K ε x - gronwallBound δ K ε y| ≤ L * |x - y| := by
  sorry

lemma gronwallBound_deriv (δ K ε : ℝ) :
    HasDerivAt (fun x => gronwallBound δ K ε x) (fun x => K * gronwallBound δ K ε x + ε) :=
by
  sorry

lemma gronwallBound_strictMono_in_x_of_posK {δ K ε : ℝ} (hK : 0 < K) (hδ : 0 ≤ δ) (hε : 0 ≤ ε) :
    StrictMono (fun x => gronwallBound δ K ε x) := by
  sorry

lemma gronwallBound_strictAnti_in_x_of_negK {δ K ε : ℝ} (hK : K < 0) (hδ : 0 ≤ δ) (hε : 0 ≤ ε) :
    StrictAnti (fun x => gronwallBound δ K ε x) := by
  sorry

lemma gronwallBound_bound_of_abs_x_le (δ K ε R : ℝ) :
    ∃ C, ∀ x, |x| ≤ R → |gronwallBound δ K ε x| ≤ C := by
  sorry

lemma gronwallBound_sub (δ K ε x y : ℝ) :
    gronwallBound δ K ε (x - y) =
      if K = 0 then δ + ε * (x - y)
      else δ * exp (K * (x - y)) + ε / K * (exp (K * (x - y)) - 1) := by
  unfold gronwallBound; split_ifs <;> simp [*]

lemma gronwallBound_add_x (δ K ε x y : ℝ) :
    gronwallBound δ K ε (x + y) =
      if K = 0 then δ + ε * (x + y)
      else δ * exp (K * (x + y)) + ε / K * (exp (K * (x + y)) - 1) := by
  unfold gronwallBound; split_ifs <;> simp [*]

lemma gronwallBound_x_sub_a_nonneg {δ K ε a x : ℝ}
    (hδ : 0 ≤ δ) (hε : 0 ≤ ε) (hK : 0 ≤ K) (hx : a ≤ x) :
    0 ≤ gronwallBound δ K ε (x - a) := by
  sorry

lemma gronwallBound_le_exp_of_nonneg (δ K ε x : ℝ)
    (hδ : 0 ≤ δ) (hε : 0 ≤ ε) (hKx : 0 ≤ K * x) :
    gronwallBound δ K ε x ≤ (δ + ε * x) * exp (K * x) := by
  sorry

lemma gronwallBound_le_linear_exp (δ K ε x : ℝ) :
    gronwallBound δ K ε x ≤ (|δ| + |ε| * |x|) * exp (|K| * |x|) := by
  sorry

lemma le_gronwallBound_of_liminf_deriv_right_le'
    {f f' : ℝ → ℝ} {δ K ε a b : ℝ}
    (hf : ContinuousOn f (Icc a b))
    (hf' : ∀ x ∈ Ico a b, HasDerivWithinAt f (f' x) (Ici x) x)
    (ha : f a ≤ δ)
    (bound : ∀ x ∈ Ico a b, f' x ≤ K * f x + ε) :
    ∀ x ∈ Icc a b, f x ≤ gronwallBound δ K ε (x - a) := by
  sorry

lemma norm_le_gronwallBound_of_norm_deriv_right_le'
    {f f' : ℝ → E} {δ K ε a b : ℝ}
    (hf : ContinuousOn f (Icc a b))
    (hf' : ∀ x ∈ Ico a b, HasDerivWithinAt f (f' x) (Ici x) x)
    (ha : ‖f a‖ ≤ δ)
    (bound : ∀ x ∈ Ico a b, ‖f' x‖ ≤ K * ‖f x‖ + ε) :
    ∀ x ∈ Icc a b, ‖f x‖ ≤ gronwallBound δ K ε (x - a) := by
  sorry

lemma norm_le_gronwallBound_of_norm_deriv_le
    {f f' : ℝ → E} {δ K ε a b : ℝ}
    (hf : ContinuousOn f (Icc a b))
    (hf' : ∀ x ∈ Icc a b, HasDerivAt f (f' x) x)
    (ha : ‖f a‖ ≤ δ)
    (bound : ∀ x ∈ Icc a b, ‖f' x‖ ≤ K * ‖f x‖ + ε) :
    ∀ x ∈ Icc a b, ‖f x‖ ≤ gronwallBound δ K ε (x - a) := by
  sorry

lemma norm_le_gronwallBound_of_norm_deriv_interval
    {f f' : ℝ → E} {δ K ε a b : ℝ}
    (hf : ContinuousOn f (Icc a b))
    (hd : DifferentiableOn ℝ f (Icc a b))
    (hf' : ∀ x ∈ Icc a b, f' x = deriv f x)
    (ha : ‖f a‖ ≤ δ)
    (bound : ∀ x ∈ Icc a b, ‖deriv f x‖ ≤ K * ‖f x‖ + ε) :
    ∀ x ∈ Icc a b, ‖f x‖ ≤ gronwallBound δ K ε (x - a) := by
  sorry

lemma dist_le_gronwallBound_of_dist_deriv_right_le
    {f g f' g' : ℝ → E} {δ K ε a b : ℝ}
    (hf : ContinuousOn f (Icc a b)) (hg : ContinuousOn g (Icc a b))
    (hf' : ∀ t ∈ Ico a b, HasDerivWithinAt f (f' t) (Ici t) t)
    (hg' : ∀ t ∈ Ico a b, HasDerivWithinAt g (g' t) (Ici t) t)
    (ha : dist (f a) (g a) ≤ δ)
    (bound : ∀ t ∈ Ico a b, dist (f' t) (g' t) ≤ K * dist (f t) (g t) + ε) :
    ∀ t ∈ Icc a b, dist (f t) (g t) ≤ gronwallBound δ K ε (t - a) := by
  sorry

lemma dist_le_gronwallBound_of_norm_deriv_sub_right_le
    {f f' : ℝ → E} {δ K ε a b : ℝ}
    (hf : ContinuousOn f (Icc a b))
    (hf' : ∀ t ∈ Ico a b, HasDerivWithinAt f (f' t) (Ici t) t)
    (ha : ‖f a‖ ≤ δ)
    (bound : ∀ t ∈ Ico a b, ‖f' t‖ ≤ K * ‖f t‖ + ε) :
    ∀ t ∈ Icc a b, ‖f t‖ ≤ gronwallBound δ K ε (t - a) := by
  sorry

lemma eq_zero_of_norm_deriv_le_mul_norm_of_eq_zero_right'
    {f f' : ℝ → E} {K a b : ℝ}
    (hf : ContinuousOn f (Icc a b))
    (hf' : ∀ x ∈ Icc a b, HasDerivAt f (f' x) x)
    (ha : f a = 0)
    (bound : ∀ x ∈ Icc a b, ‖f' x‖ ≤ K * ‖f x‖) :
    ∀ x ∈ Icc a b, f x = 0 := by
  sorry

lemma eq_zero_of_abs_deriv_le_mul_abs_self_of_eq_zero_left
    {f f' : ℝ → E} {K a b : ℝ}
    (hf : ContinuousOn f (Icc a b))
    (hf' : ∀ x ∈ Ioc a b, HasDerivWithinAt f (f' x) (Iic x) x)
    (hb : f b = 0)
    (bound : ∀ x ∈ Ioc a b, ‖f' x‖ ≤ K * ‖f x‖) :
    ∀ x ∈ Icc a b, f x = 0 := by
  sorry

lemma eq_zero_of_abs_deriv_le_mul_abs_self_of_eq_zero_on_dense
    {f f' : ℝ → E} {K : ℝ}
    (hf : Continuous f)
    (hf' : ∀ x, HasDerivAt f (f' x) x)
    (hzero : ∀ x ∈ (Set.Icc (0 : ℝ) 1), f x = 0)
    (bound : ∀ x, ‖f' x‖ ≤ K * ‖f x‖) :
    ∀ x, f x = 0 := by
  sorry

lemma dist_le_of_approx_trajectories_ODE_interval_symmetric
    {v : ℝ → E → E} {s : ℝ → Set E} {K : ℝ≥0}
    {f g f' g' : ℝ → E} {a b : ℝ} {εf εg δ : ℝ}
    (hv : ∀ t ∈ Icc a b, LipschitzOnWith K (v t) (s t))
    (hf : ContinuousOn f (Icc a b))
    (hf' : ∀ t ∈ Icc a b, HasDerivAt f (f' t) t)
    (f_bound : ∀ t ∈ Icc a b, dist (f' t) (v t (f t)) ≤ εf)
    (hfs : ∀ t ∈ Icc a b, f t ∈ s t)
    (hg : ContinuousOn g (Icc a b))
    (hg' : ∀ t ∈ Icc a b, HasDerivAt g (g' t) t)
    (g_bound : ∀ t ∈ Icc a b, dist (g' t) (v t (g t)) ≤ εg)
    (hgs : ∀ t ∈ Icc a b, g t ∈ s t)
    (ha : dist (f a) (g a) ≤ δ) :
    ∀ t ∈ Icc a b, dist (f t) (g t) ≤ gronwallBound δ K (εf + εg) (t - a) := by
  sorry

lemma dist_le_of_approx_trajectories_ODE_centered
    {v : ℝ → E → E} {K : ℝ≥0}
    {f g f' g' : ℝ → E} {εf εg δ : ℝ} {t₀ : ℝ}
    (hv : ∀ t, LipschitzWith K (v t))
    (hf : ∀ t, HasDerivAt f (f' t) t)
    (f_bound : ∀ t, dist (f' t) (v t (f t)) ≤ εf)
    (hg : ∀ t, HasDerivAt g (g' t) t)
    (g_bound : ∀ t, dist (g' t) (v t (g t)) ≤ εg)
    (h0 : dist (f t₀) (g t₀) ≤ δ) :
    ∀ t, dist (f t) (g t) ≤ gronwallBound δ K (εf + εg) (t - t₀) := by
  sorry

lemma dist_le_of_trajectories_ODE_symm
    {v : ℝ → E → E} {K : ℝ≥0}
    {f g : ℝ → E} {a b : ℝ} {δ : ℝ}
    (hv : ∀ t, LipschitzWith K (v t))
    (hf : ∀ t ∈ Icc a b, HasDerivAt f (v t (f t)) t)
    (hg : ∀ t ∈ Icc a b, HasDerivAt g (v t (g t)) t)
    (ha : dist (f a) (g a) ≤ δ) :
    ∀ t ∈ Icc a b, dist (f t) (g t) ≤ δ * exp (K * (t - a)) := by
  sorry

lemma dist_le_of_trajectories_ODE_centered
    {v : ℝ → E → E} {K : ℝ≥0}
    {f g : ℝ → E} {t₀ : ℝ} {δ : ℝ}
    (hv : ∀ t, LipschitzWith K (v t))
    (hf : ∀ t, HasDerivAt f (v t (f t)) t)
    (hg : ∀ t, HasDerivAt g (v t (g t)) t)
    (h0 : dist (f t₀) (g t₀) ≤ δ) :
    ∀ t, dist (f t) (g t) ≤ δ * exp (K * (t - t₀)) := by
  sorry

lemma ODE_solution_unique_on_Ioo_of_mem
    {v : ℝ → E → E} {s : ℝ → Set E} {K : ℝ≥0}
    {f g : ℝ → E} {a b t₀ : ℝ}
    (hv : ∀ t ∈ Ioo a b, LipschitzOnWith K (v t) (s t))
    (hf : ∀ t ∈ Ioo a b, HasDerivAt f (v t (f t)) t ∧ f t ∈ s t)
    (hg : ∀ t ∈ Ioo a b, HasDerivAt g (v t (g t)) t ∧ g t ∈ s t)
    (ht₀ : t₀ ∈ Ioo a b) (h0 : f t₀ = g t₀) :
    EqOn f g (Ioo a b) := by
  sorry

lemma ODE_solution_unique_on_Univ
    {v : ℝ → E → E} {K : ℝ≥0}
    {f g : ℝ → E} {t₀ : ℝ}
    (hv : ∀ t, LipschitzWith K (v t))
    (hf : ∀ t, HasDerivAt f (v t (f t)) t)
    (hg : ∀ t, HasDerivAt g (v t (g t)) t)
    (h0 : f t₀ = g t₀) :
    f = g := by
  sorry

lemma ODE_solution_unique_local'
    {v : ℝ → E → E} {s : ℝ → Set E} {K : ℝ≥0}
    {f g : ℝ → E} {t₀ : ℝ}
    (hv : ∀ᶠ t in 𝓝 t₀, LipschitzWith K (v t))
    (hf : ∀ᶠ t in 𝓝 t₀, HasDerivAt f (v t (f t)) t)
    (hg : ∀ᶠ t in 𝓝 t₀, HasDerivAt g (v t (g t)) t)
    (h0 : f t₀ = g t₀) :
    f =ᶠ[𝓝 t₀] g := by
  sorry

lemma ODE_solution_unique_of_eventually'
    {v : ℝ → E → E} {s : ℝ → Set E} {K : ℝ≥0}
    {f g : ℝ → E} {t₀ : ℝ}
    (hv : ∀ᶠ t in 𝓝 t₀, LipschitzOnWith K (v t) (s t))
    (hf : ∀ᶠ t in 𝓝 t₀, DifferentiableAt ℝ f t ∧ HasDerivAt f (v t (f t)) t ∧ f t ∈ s t)
    (hg : ∀ᶠ t in 𝓝 t₀, DifferentiableAt ℝ g t ∧ HasDerivAt g (v t (g t)) t ∧ g t ∈ s t)
    (h0 : f t₀ = g t₀) :
    f =ᶠ[𝓝 t₀] g := by
  sorry

lemma ODE_solution_unique_of_mem_closed_ball
    {v : ℝ → E → E} {K : ℝ≥0} {R : ℝ}
    {f g : ℝ → E} {a b t₀ : ℝ}
    (hv : ∀ t ∈ Icc a b, LipschitzOnWith K (v t) (Metric.closedBall (f t₀) R))
    (hf : ∀ t ∈ Icc a b, HasDerivAt f (v t (f t)) t ∧ dist (f t) (f t₀) ≤ R)
    (hg : ∀ t ∈ Icc a b, HasDerivAt g (v t (g t)) t ∧ dist (g t) (f t₀) ≤ R)
    (ht₀ : t₀ ∈ Icc a b)
    (h0 : f t₀ = g t₀) :
    EqOn f g (Icc a b) := by
  sorry

lemma ODE_solution_unique_of_mem_closedBall_time_dependent
    {v : ℝ → E → E} {s : ℝ → Set E} {K : ℝ≥0} {R : ℝ}
    {f g : ℝ → E} {a b t₀ : ℝ}
    (hv : ∀ t ∈ Icc a b, LipschitzOnWith K (v t) (s t))
    (hs : ∀ t ∈ Icc a b, s t ⊆ Metric.closedBall (f t₀) R)
    (hf : ∀ t ∈ Icc a b, HasDerivAt f (v t (f t)) t ∧ f t ∈ s t)
    (hg : ∀ t ∈ Icc a b, HasDerivAt g (v t (g t)) t ∧ g t ∈ s t)
    (ht₀ : t₀ ∈ Icc a b)
    (h0 : f t₀ = g t₀) :
    EqOn f g (Icc a b) := by
  sorry

lemma ODE_solution_stable_under_small_perturbation
    {v : ℝ → E → E} {K : ℝ≥0}
    {f g f' g' : ℝ → E} {a b : ℝ} {ε δ : ℝ}
    (hv : ∀ t, LipschitzWith K (v t))
    (hf : ContinuousOn f (Icc a b))
    (hf' : ∀ t ∈ Ico a b, HasDerivWithinAt f (f' t) (Ici t) t)
    (hg : ContinuousOn g (Icc a b))
    (hg' : ∀ t ∈ Ico a b, HasDerivWithinAt g (g' t) (Ici t) t)
    (f_bound : ∀ t ∈ Ico a b, dist (f' t) (v t (f t)) ≤ ε)
    (g_bound : ∀ t ∈ Ico a b, dist (g' t) (v t (g t)) ≤ ε)
    (h0 : dist (f a) (g a) ≤ δ) :
    ∀ t ∈ Icc a b, dist (f t) (g t) ≤ gronwallBound δ K (2 * ε) (t - a) := by
  sorry

lemma ODE_solution_maximal_principle_like
    {v : ℝ → E → E} {K : ℝ≥0}
    {f : ℝ → E} {a b : ℝ} {M : ℝ}
    (hv : ∀ t, LipschitzWith K (v t))
    (hf : ContinuousOn f (Icc a b))
    (hf' : ∀ t ∈ Ico a b, HasDerivWithinAt f (v t (f t)) (Ici t) t)
    (ha : ‖f a‖ ≤ M)
    (bound : ∀ t ∈ Ico a b, ‖v t (f t)‖ ≤ K * ‖f t‖) :
    ∀ t ∈ Icc a b, ‖f t‖ ≤ M * exp (K * (t - a)) := by
  sorry

lemma ODE_solution_norm_bounded_of_bounded_rhs
    {v : ℝ → E → E} {K : ℝ≥0}
    {f : ℝ → E} {a b : ℝ} {M C : ℝ}
    (hv : ∀ t, LipschitzWith K (v t))
    (hf : ContinuousOn f (Icc a b))
    (hf' : ∀ t ∈ Ico a b, HasDerivWithinAt f (v t (f t)) (Ici t) t)
    (h0 : ‖f a‖ ≤ M)
    (bound : ∀ t ∈ Ico a b, ‖v t (f t)‖ ≤ K * ‖f t‖ + C) :
    ∀ t ∈ Icc a b, ‖f t‖ ≤ gronwallBound M K C (t - a) := by
  sorry

lemma gronwallBound_integral_bound
    {φ : ℝ → ℝ} {δ K ε a b : ℝ}
    (hφ : ContinuousOn φ (Icc a b))
    (hφineq : ∀ x ∈ Icc a b, φ x ≤ K * ∫ y in a..x, φ y + ε * (x - a))
    (hδ : φ a ≤ δ) :
    ∀ x ∈ Icc a b, φ x ≤ gronwallBound δ K ε (x - a) := by
  sorry

lemma gronwallBound_limit_ε_to_zero {δ K x : ℝ} (hK : K ≠ 0) :
    Tendsto (fun ε => gronwallBound δ K ε x) (𝓝 0) (𝓝 (δ * exp (K * x))) := by
  sorry

lemma gronwallBound_limit_K_to_zero {δ ε x : ℝ} :
    Tendsto (fun K => gronwallBound δ K ε x) (𝓝 0) (𝓝 (δ + ε * x)) := by
  sorry

lemma gronwallBound_smooth_in_parameters :
    ContDiff ℝ 1 (fun p : ℝ × ℝ × ℝ × ℝ => gronwallBound p.1.1 p.1.2 p.2.1 p.2.2) := by
  sorry

lemma ODE_solution_unique_on_segment
    {v : ℝ → E → E} {K : ℝ≥0}
    {f g : ℝ → E} {a b : ℝ}
    (hv : ∀ t ∈ Icc a b, LipschitzWith K (v t))
    (hf : ∀ t ∈ Icc a b, HasDerivAt f (v t (f t)) t)
    (hg : ∀ t ∈ Icc a b, HasDerivAt g (v t (g t)) t)
    (ha : f a = g a) :
    EqOn f g (Icc a b) := by
  sorry

lemma ODE_solution_unique_on_segment' 
    {v : ℝ → E → E} {K : ℝ≥0}
    {f g : ℝ → E} {a b : ℝ}
    (hv : ∀ t, LipschitzWith K (v t))
    (hf : DifferentiableOn ℝ f (Icc a b))
    (hg : DifferentiableOn ℝ g (Icc a b))
    (hf' : ∀ t ∈ Icc a b, deriv f t = v t (f t))
    (hg' : ∀ t ∈ Icc a b, deriv g t = v t (g t))
    (ha : f a = g a) :
    EqOn f g (Icc a b) := by
  sorry

lemma gronwallBound_nonexpansive_in_δ
    {δ₁ δ₂ K ε x : ℝ} :
    |gronwallBound δ₁ K ε x - gronwallBound δ₂ K ε x| ≤ |δ₁ - δ₂| * exp (|K| * |x|) := by
  sorry

lemma gronwallBound_nonexpansive_in_ε
    {δ K ε₁ ε₂ x : ℝ} :
    |gronwallBound δ K ε₁ x - gronwallBound δ K ε₂ x| ≤
      |ε₁ - ε₂| * |x| * exp (|K| * |x|) := by
  sorry

lemma gronwallBound_add_bound
    {δ K ε x : ℝ} :
    gronwallBound δ K ε x ≤ gronwallBound δ K 0 x + gronwallBound 0 K ε x := by
  sorry

lemma gronwallBound_compare_K
    {δ K₁ K₂ ε x : ℝ} (hK : 0 ≤ K₁) (hK₂ : K₁ ≤ K₂) (hδ : 0 ≤ δ) (hε : 0 ≤ ε) (hx : 0 ≤ x) :
    gronwallBound δ K₁ ε x ≤ gronwallBound δ K₂ ε x := by
  sorry

lemma gronwallBound_compare_x
    {δ K ε x₁ x₂ : ℝ} (hx : x₁ ≤ x₂)
    (hδ : 0 ≤ δ) (hε : 0 ≤ ε) (hK : 0 ≤ K) :
    gronwallBound δ K ε x₁ ≤ gronwallBound δ K ε x₂ := by
  sorry

lemma gronwallBound_add_x_nonneg
    {δ K ε x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hδ : 0 ≤ δ) (hε : 0 ≤ ε) (hK : 0 ≤ K) :
    gronwallBound δ K ε (x + y) ≤
      gronwallBound δ K ε x * exp (K * y) + (ε / K) * (exp (K * (x + y)) - exp (K * x)) := by
  sorry

lemma gronwallBound_bound_by_exp_with_shift
    {δ K ε x : ℝ} :
    ∃ C, ∀ x, |gronwallBound δ K ε x| ≤ C * exp (|K| * |x|) := by
  sorry

lemma gronwallBound_limit_at_infty_nonposK
    {δ K ε : ℝ} (hK : K < 0) :
    Tendsto (fun x => gronwallBound δ K ε x) atTop (𝓝 (ε / K)) := by
  sorry

lemma gronwallBound_limit_at_infty_zeroK
    {δ ε : ℝ} :
    Tendsto (fun x => gronwallBound δ 0 ε x / x) atTop (𝓝 ε) := by
  sorry

lemma gronwallBound_limit_at_zero
    {δ K ε : ℝ} :
    Tendsto (fun x => gronwallBound δ K ε x) (𝓝 0) (𝓝 δ) := by
  sorry

lemma gronwallBound_integrable_on_compact
    {δ K ε a b : ℝ} :
    IntervalIntegrable (fun x => gronwallBound δ K ε x) volume a b := by
  sorry

lemma gronwallBound_ae_stronglyMeasurable
    {δ K ε : ℝ} :
    AEStronglyMeasurable (fun x : ℝ => gronwallBound δ K ε x) volume := by
  sorry

lemma gronwallBound_hasDerivAt_real
    {δ K ε : ℝ} :
    HasDerivAt (fun x : ℝ => gronwallBound δ K ε x)
      (fun x => K * gronwallBound δ K ε x + ε) := by
  sorry

lemma gronwallBound_solve_linearODE
    {δ K ε : ℝ} :
    ∀ x, gronwallBound δ K ε x =
      δ * exp (K * x) + ∫ t in (0)..x, ε * exp (K * (x - t)) := by
  sorry

lemma ODE_solution_unique_of_mem_Icc_and_eq_at_two_points
    {v : ℝ → E → E} {s : ℝ → Set E} {K : ℝ≥0}
    {f g : ℝ → E} {a b t₁ t₂ : ℝ}
    (hv : ∀ t ∈ Ioo a b, LipschitzOnWith K (v t) (s t))
    (hf : ∀ t ∈ Ioo a b, HasDerivAt f (v t (f t)) t ∧ f t ∈ s t)
    (hg : ∀ t ∈ Ioo a b, HasDerivAt g (v t (g t)) t ∧ g t ∈ s t)
    (ht₁ : t₁ ∈ Ioo a b) (ht₂ : t₂ ∈ Ioo a b)
    (heq₁ : f t₁ = g t₁) (heq₂ : f t₂ = g t₂) :
    EqOn f g (Ioo a b) := by
  sorry

lemma ODE_solution_unique_of_mem_Icc_and_eq_at_point
    {v : ℝ → E → E} {s : ℝ → Set E} {K : ℝ≥0}
    {f g : ℝ → E} {a b t₀ : ℝ}
    (hv : ∀ t ∈ Ioo a b, LipschitzOnWith K (v t) (s t))
    (hf : ∀ t ∈ Ioo a b, HasDerivAt f (v t (f t)) t ∧ f t ∈ s t)
    (hg : ∀ t ∈ Ioo a b, HasDerivAt g (v t (g t)) t ∧ g t ∈ s t)
    (ht₀ : t₀ ∈ Ioo a b) (heq : f t₀ = g t₀) :
    EqOn f g (Icc a b) := by
  sorry

lemma norm_le_gronwallBound_of_norm_deriv_right_le_nonnegK
    {f f' : ℝ → E} {δ K ε a b : ℝ}
    (hK : 0 ≤ K)
    (hf : ContinuousOn f (Icc a b))
    (hf' : ∀ x ∈ Ico a b, HasDerivWithinAt f (f' x) (Ici x) x)
    (ha : ‖f a‖ ≤ δ)
    (bound : ∀ x ∈ Ico a b, ‖f' x‖ ≤ K * ‖f x‖ + ε) :
    ∀ x ∈ Icc a b, ‖f x‖ ≤ gronwallBound δ K ε (x - a) := by
  sorry

lemma norm_le_gronwallBound_of_norm_deriv_right_le_nonposK
    {f f' : ℝ → E} {δ K ε a b : ℝ}
    (hK : K ≤ 0)
    (hf : ContinuousOn f (Icc a b))
    (hf' : ∀ x ∈ Ico a b, HasDerivWithinAt f (f' x) (Ici x) x)
    (ha : ‖f a‖ ≤ δ)
    (bound : ∀ x ∈ Ico a b, ‖f' x‖ ≤ K * ‖f x‖ + ε) :
    ∀ x ∈ Icc a b, ‖f x‖ ≤ gronwallBound δ K ε (x - a) := by
  sorry
