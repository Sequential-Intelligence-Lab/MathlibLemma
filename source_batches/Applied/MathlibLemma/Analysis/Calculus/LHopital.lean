import Mathlib

/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/

lemma HasDerivAt.lhopital_zero_right_on_Ioo_of_eqOn
    {a b : ℝ} {f f₁ g g₁ f' g' : ℝ → ℝ} {l : Filter ℝ}
    (hab : a < b)
    (hf : ∀ x ∈ Ioo a b, HasDerivAt f (f' x) x)
    (hg : ∀ x ∈ Ioo a b, HasDerivAt g (g' x) x)
    (hfg' : ∀ x ∈ Ioo a b, g' x ≠ 0)
    (hf₁ : ∀ᵉ x in 𝓝[>] a, f x = f₁ x)
    (hg₁ : ∀ᵉ x in 𝓝[>] a, g x = g₁ x)
    (hf'a : Tendsto f (𝓝[>] a) (𝓝 0))
    (hg'a : Tendsto g (𝓝[>] a) (𝓝 0))
    (hdiv : Tendsto (fun x => f' x / g' x) (𝓝[>] a) l) :
    Tendsto (fun x => f₁ x / g₁ x) (𝓝[>] a) l := by
  sorry

lemma HasDerivAt.lhopital_zero_left_on_Ioo_of_eqOn
    {a b : ℝ} {f f₁ g g₁ f' g' : ℝ → ℝ} {l : Filter ℝ}
    (hab : a < b)
    (hf : ∀ x ∈ Ioo a b, HasDerivAt f (f' x) x)
    (hg : ∀ x ∈ Ioo a b, HasDerivAt g (g' x) x)
    (hfg' : ∀ x ∈ Ioo a b, g' x ≠ 0)
    (hf₁ : ∀ᵉ x in 𝓝[<] b, f x = f₁ x)
    (hg₁ : ∀ᵉ x in 𝓝[<] b, g x = g₁ x)
    (hf'b : Tendsto f (𝓝[<] b) (𝓝 0))
    (hg'b : Tendsto g (𝓝[<] b) (𝓝 0))
    (hdiv : Tendsto (fun x => f' x / g' x) (𝓝[<] b) l) :
    Tendsto (fun x => f₁ x / g₁ x) (𝓝[<] b) l := by
  sorry

lemma HasDerivAt.lhopital_zero_right_on_Ioo_of_tendsto_mul
    {a b : ℝ} {f g h f' g' : ℝ → ℝ} {l : Filter ℝ}
    (hab : a < b)
    (hf : ∀ x ∈ Ioo a b, HasDerivAt f (f' x) x)
    (hg : ∀ x ∈ Ioo a b, HasDerivAt g (g' x) x)
    (hgz : ∀ x ∈ Ioo a b, g x ≠ 0)
    (hg' : ∀ x ∈ Ioo a b, g' x ≠ 0)
    (hfa : Tendsto f (𝓝[>] a) (𝓝 0))
    (hga : Tendsto g (𝓝[>] a) (𝓝 0))
    (htend : Tendsto (fun x => h x * f' x / g' x) (𝓝[>] a) l) :
    Tendsto (fun x => h x * f x / g x) (𝓝[>] a) l := by
  sorry

lemma HasDerivAt.lhopital_zero_nhdsNE_of_stronger_rate
    {a : ℝ} {f g f' g' : ℝ → ℝ} {l : Filter ℝ}
    (hff' : ∀ᶠ x in 𝓝[≠] a, HasDerivAt f (f' x) x)
    (hgg' : ∀ᶠ x in 𝓝[≠] a, HasDerivAt g (g' x) x)
    (hg' : ∀ᶠ x in 𝓝[≠] a, g' x ≠ 0)
    (hfa : Tendsto f (𝓝[≠] a) (𝓝 0))
    (hga : Tendsto g (𝓝[≠] a) (𝓝 0))
    (hf'o : Tendsto (fun x => f' x / g' x) (𝓝[≠] a) l)
    (hsmall : ∀ᶠ x in 𝓝[≠] a, ‖f' x / g' x‖ ≤ ‖f x / g x‖) :
    Tendsto (fun x => f x / g x) (𝓝[≠] a) l := by
  sorry

lemma HasDerivAt.lhopital_zero_nhdsGT_real
    {a : ℝ} {f g f' g' : ℝ → ℝ}
    (hff' : ∀ᶠ x in 𝓝[>] a, HasDerivAt f (f' x) x)
    (hgg' : ∀ᶠ x in 𝓝[>] a, HasDerivAt g (g' x) x)
    (hg' : ∀ᶠ x in 𝓝[>] a, g' x ≠ 0)
    (hfa : Tendsto f (𝓝[>] a) (𝓝 0))
    (hga : Tendsto g (𝓝[>] a) (𝓝 0))
    (hdiv0 : Tendsto (fun x => f' x / g' x) (𝓝[>] a) (𝓝 0)) :
    Tendsto (fun x => f x / g x) (𝓝[>] a) (𝓝 0) := by
  sorry

lemma HasDerivAt.lhopital_zero_nhdsGT_of_tendsto_infty
    {a : ℝ} {f g f' g' : ℝ → ℝ}
    (hff' : ∀ᶠ x in 𝓝[>] a, HasDerivAt f (f' x) x)
    (hgg' : ∀ᶠ x in 𝓝[>] a, HasDerivAt g (g' x) x)
    (hg' : ∀ᶠ x in 𝓝[>] a, g' x ≠ 0)
    (hfa : Tendsto f (𝓝[>] a) (𝓝 0))
    (hga : Tendsto g (𝓝[>] a) (𝓝 0))
    (hdiv : Tendsto (fun x => f' x / g' x) (𝓝[>] a) atTop) :
    Tendsto (fun x => f x / g x) (𝓝[>] a) atTop := by
  sorry

lemma HasDerivAt.lhopital_zero_nhdsLT_of_tendsto_infty
    {a : ℝ} {f g f' g' : ℝ → ℝ}
    (hff' : ∀ᶠ x in 𝓝[<] a, HasDerivAt f (f' x) x)
    (hgg' : ∀ᶠ x in 𝓝[<] a, HasDerivAt g (g' x) x)
    (hg' : ∀ᶠ x in 𝓝[<] a, g' x ≠ 0)
    (hfa : Tendsto f (𝓝[<] a) (𝓝 0))
    (hga : Tendsto g (𝓝[<] a) (𝓝 0))
    (hdiv : Tendsto (fun x => f' x / g' x) (𝓝[<] a) atTop) :
    Tendsto (fun x => f x / g x) (𝓝[<] a) atTop := by
  sorry

lemma HasDerivAt.lhopital_zero_nhdsNE_symm
    {a : ℝ} {f g f' g' : ℝ → ℝ}
    (h1 : ∀ᶠ x in 𝓝[≠] a, HasDerivAt f (f' x) x)
    (h2 : ∀ᶠ x in 𝓝[≠] a, HasDerivAt g (g' x) x)
    (hg' : ∀ᶠ x in 𝓝[≠] a, g' x ≠ 0)
    (hf' : ∀ᶠ x in 𝓝[≠] a, f' x ≠ 0)
    (hfa : Tendsto f (𝓝[≠] a) (𝓝 0))
    (hga : Tendsto g (𝓝[≠] a) (𝓝 0))
    (hdiv : Tendsto (fun x => f' x / g' x) (𝓝[≠] a) (𝓝 0)) :
    Tendsto (fun x => g' x / f' x) (𝓝[≠] a) (𝓝 0) := by
  sorry

lemma HasDerivAt.lhopital_zero_nhdsNE_comp
    {a : ℝ} {φ f g f' g' : ℝ → ℝ} {l : Filter ℝ}
    (hφ : ∀ᶠ x in 𝓝[≠] a, HasDerivAt φ 1 x)
    (hmono : ∀ᶠ x in 𝓝[≠] a, StrictMono φ)
    (hff' : ∀ᶠ y in 𝓝[≠] (φ a), HasDerivAt f (f' y) y)
    (hgg' : ∀ᶠ y in 𝓝[≠] (φ a), HasDerivAt g (g' y) y)
    (hg' : ∀ᶠ y in 𝓝[≠] (φ a), g' y ≠ 0)
    (hfa : Tendsto f (𝓝[≠] (φ a)) (𝓝 0))
    (hga : Tendsto g (𝓝[≠] (φ a)) (𝓝 0))
    (hdiv : Tendsto (fun y => f' y / g' y) (𝓝[≠] (φ a)) l) :
    Tendsto (fun x => f (φ x) / g (φ x)) (𝓝[≠] a) l := by
  sorry

lemma HasDerivAt.lhopital_zero_nhdsNE_of_tendsto_sub
    {a : ℝ} {f g f' g' : ℝ → ℝ}
    (hff' : ∀ᶠ x in 𝓝[≠] a, HasDerivAt f (f' x) x)
    (hgg' : ∀ᶠ x in 𝓝[≠] a, HasDerivAt g (g' x) x)
    (hg' : ∀ᶠ x in 𝓝[≠] a, g' x ≠ 0)
    (hlim : Tendsto (fun x => f x - g x) (𝓝[≠] a) (𝓝 0))
    (hga : Tendsto g (𝓝[≠] a) (𝓝 0))
    (hdiv : Tendsto (fun x => (f' x - g' x) / g' x) (𝓝[≠] a) (𝓝 0)) :
    Tendsto (fun x => (f x - g x) / g x) (𝓝[≠] a) (𝓝 0) := by
  sorry

lemma HasDerivAt.lhopital_zero_nhdsNE_norm
    {a : ℝ} {f g f' g' : ℝ → ℝ}
    (hff' : ∀ᶠ x in 𝓝[≠] a, HasDerivAt f (f' x) x)
    (hgg' : ∀ᶠ x in 𝓝[≠] a, HasDerivAt g (g' x) x)
    (hg' : ∀ᶠ x in 𝓝[≠] a, g' x ≠ 0)
    (hfa : Tendsto f (𝓝[≠] a) (𝓝 0))
    (hga : Tendsto g (𝓝[≠] a) (𝓝 0))
    (hnorm : Tendsto (fun x => ‖f' x / g' x‖) (𝓝[≠] a) (𝓝 0)) :
    Tendsto (fun x => ‖f x / g x‖) (𝓝[≠] a) (𝓝 0) := by
  sorry

lemma HasDerivAt.lhopital_zero_atTop_of_cocompact
    {f g f' g' : ℝ → ℝ} {l : Filter ℝ}
    (hc : l ≤ Filter.cocompact ℝ)
    (hff' : ∀ᶠ x in atTop, HasDerivAt f (f' x) x)
    (hgg' : ∀ᶠ x in atTop, HasDerivAt g (g' x) x)
    (hg' : ∀ᶠ x in atTop, g' x ≠ 0)
    (hftop : Tendsto f atTop (𝓝 0))
    (hgtop : Tendsto g atTop (𝓝 0))
    (hdiv : Tendsto (fun x => f' x / g' x) atTop l) :
    Tendsto (fun x => f x / g x) atTop l := by
  sorry

lemma deriv.lhopital_zero_nhdsNE_of_strictMono
    {a : ℝ} {f g : ℝ → ℝ}
    (hdf : ∀ᶠ x in 𝓝[≠] a, DifferentiableAt ℝ f x)
    (hdg : ∀ᶠ x in 𝓝[≠] a, DifferentiableAt ℝ g x)
    (hg' : ∀ᶠ x in 𝓝[≠] a, deriv g x ≠ 0)
    (hmono : ∀ᶠ x in 𝓝[≠] a, StrictMono g)
    (hfa : Tendsto f (𝓝[≠] a) (𝓝 0))
    (hga : Tendsto g (𝓝[≠] a) (𝓝 0))
    (hdiv : Tendsto (fun x => deriv f x / deriv g x) (𝓝[≠] a) (𝓝 0)) :
    Tendsto (fun x => f x / g x) (𝓝[≠] a) (𝓝 0) := by
  sorry

lemma deriv.lhopital_zero_nhdsGT_norm
    {a : ℝ} {f g : ℝ → ℝ}
    (hdf : ∀ᶠ x in 𝓝[>] a, DifferentiableAt ℝ f x)
    (hdg : ∀ᶠ x in 𝓝[>] a, DifferentiableAt ℝ g x)
    (hg' : ∀ᶠ x in 𝓝[>] a, deriv g x ≠ 0)
    (hfa : Tendsto f (𝓝[>] a) (𝓝 0))
    (hga : Tendsto g (𝓝[>] a) (𝓝 0))
    (hnorm : Tendsto (fun x => ‖deriv f x / deriv g x‖) (𝓝[>] a) (𝓝 0)) :
    Tendsto (fun x => ‖f x / g x‖) (𝓝[>] a) (𝓝 0) := by
  sorry

lemma deriv.lhopital_zero_nhdsLT_real
    {a : ℝ} {f g : ℝ → ℝ}
    (hdf : ∀ᶠ x in 𝓝[<] a, DifferentiableAt ℝ f x)
    (hdg : ∀ᶠ x in 𝓝[<] a, DifferentiableAt ℝ g x)
    (hg' : ∀ᶠ x in 𝓝[<] a, deriv g x ≠ 0)
    (hfa : Tendsto f (𝓝[<] a) (𝓝 0))
    (hga : Tendsto g (𝓝[<] a) (𝓝 0))
    (hdiv0 : Tendsto (fun x => deriv f x / deriv g x) (𝓝[<] a) (𝓝 0)) :
    Tendsto (fun x => f x / g x) (𝓝[<] a) (𝓝 0) := by
  sorry

lemma deriv.lhopital_zero_atTop_real
    {f g : ℝ → ℝ}
    (hdf : ∀ᶠ x in atTop, DifferentiableAt ℝ f x)
    (hdg : ∀ᶠ x in atTop, DifferentiableAt ℝ g x)
    (hg' : ∀ᶠ x in atTop, deriv g x ≠ 0)
    (hftop : Tendsto f atTop (𝓝 0))
    (hgtop : Tendsto g atTop (𝓝 0))
    (hdiv0 : Tendsto (fun x => deriv f x / deriv g x) atTop (𝓝 0)) :
    Tendsto (fun x => f x / g x) atTop (𝓝 0) := by
  sorry

lemma deriv.lhopital_zero_atBot_real
    {f g : ℝ → ℝ}
    (hdf : ∀ᶠ x in atBot, DifferentiableAt ℝ f x)
    (hdg : ∀ᶠ x in atBot, DifferentiableAt ℝ g x)
    (hg' : ∀ᶠ x in atBot, deriv g x ≠ 0)
    (hfbot : Tendsto f atBot (𝓝 0))
    (hgbot : Tendsto g atBot (𝓝 0))
    (hdiv0 : Tendsto (fun x => deriv f x / deriv g x) atBot (𝓝 0)) :
    Tendsto (fun x => f x / g x) atBot (𝓝 0) := by
  sorry

lemma deriv.lhopital_zero_nhds_of_hasDerivAt
    {a : ℝ} {f g : ℝ → ℝ} {f' g' : ℝ}
    (hf : HasDerivAt f f' a)
    (hg : HasDerivAt g g' a)
    (hg'0 : g' ≠ 0)
    (hfa : Tendsto f (𝓝 a) (𝓝 0))
    (hga : Tendsto g (𝓝 a) (𝓝 0)) :
    Tendsto (fun x => f x / g x) (𝓝[≠] a) (𝓝 (f' / g')) := by
  sorry

lemma deriv.lhopital_zero_nhds_of_two_sided
    {a : ℝ} {f g : ℝ → ℝ}
    (hdf : ∀ᶠ x in 𝓝 a, DifferentiableAt ℝ f x)
    (hdg : ∀ᶠ x in 𝓝 a, DifferentiableAt ℝ g x)
    (hg' : ∀ᶠ x in 𝓝 a, deriv g x ≠ 0)
    (hfa : Tendsto f (𝓝 a) (𝓝 0))
    (hga : Tendsto g (𝓝 a) (𝓝 0))
    (hdiv : Tendsto (fun x => deriv f x / deriv g x) (𝓝 a) (𝓝 0)) :
    Tendsto (fun x => f x / g x) (𝓝 a) (𝓝 0) := by
  sorry

lemma deriv.lhopital_zero_atTop_of_monotone
    {f g : ℝ → ℝ}
    (hdf : ∀ᶠ x in atTop, DifferentiableAt ℝ f x)
    (hdg : ∀ᶠ x in atTop, DifferentiableAt ℝ g x)
    (hmono : ∀ᶠ x in atTop, Monotone g)
    (hg' : ∀ᶠ x in atTop, deriv g x ≠ 0)
    (hftop : Tendsto f atTop (𝓝 0))
    (hgtop : Tendsto g atTop (𝓝 0))
    (hdiv : Tendsto (fun x => deriv f x / deriv g x) atTop atTop) :
    Tendsto (fun x => f x / g x) atTop atTop := by
  sorry

/-
  Interaction lemmas between L'Hôpital’s rule and integrals, series, inequalities, etc.
-/

lemma HasDerivAt.lhopital_integral_limit
    {a b : ℝ} {f g f' g' : ℝ → ℝ} {μ : Measure ℝ}
    (hab : a < b)
    (hf : ∀ x ∈ Ioo a b, HasDerivAt f (f' x) x)
    (hg : ∀ x ∈ Ioo a b, HasDerivAt g (g' x) x)
    (hg' : ∀ x ∈ Ioo a b, g' x ≠ 0)
    (hfa : Tendsto f (𝓝[>] a) (𝓝 0))
    (hga : Tendsto g (𝓝[>] a) (𝓝 0))
    (hdiv : Tendsto (fun x => f' x / g' x) (𝓝[>] a) (𝓝 0))
    (hint : IntegrableOn (fun x => f' x / g' x) (Ioo a b) μ) :
    Tendsto (fun t => ∫ x in Ioc a t, f x / g x ∂μ) (𝓝[>] a) (𝓝 0) := by
  sorry

lemma HasDerivAt.lhopital_series_limit
    {f g : ℕ → ℝ} {f' g' : ℕ → ℝ} {l : Filter ℝ}
    (hf : ∀ n, f n = f' n)
    (hg : ∀ n, g n = g' n)
    (hgz : ∀ n, g' n ≠ 0)
    (hfsum : Summable f)
    (hgsum : Summable g)
    (hdiv : Tendsto (fun n => f' n / g' n) atTop l) :
    Tendsto (fun n => (∑ k in Finset.range n, f k) / (∑ k in Finset.range n, g k)) atTop l := by
  sorry

lemma HasDerivAt.lhopital_zero_nhdsNE_le
    {a : ℝ} {f g f' g' : ℝ → ℝ}
    (hff' : ∀ᶠ x in 𝓝[≠] a, HasDerivAt f (f' x) x)
    (hgg' : ∀ᶠ x in 𝓝[≠] a, HasDerivAt g (g' x) x)
    (hg'0 : ∀ᶠ x in 𝓝[≠] a, 0 < g' x)
    (hfa : Tendsto f (𝓝[≠] a) (𝓝 0))
    (hga : Tendsto g (𝓝[≠] a) (𝓝 0))
    (hineq : ∀ᶠ x in 𝓝[≠] a, f' x ≤ g' x) :
    ∀ᶠ x in 𝓝[≠] a, f x ≤ g x := by
  sorry

lemma deriv.lhopital_zero_nhdsNE_le
    {a : ℝ} {f g : ℝ → ℝ}
    (hdf : ∀ᶠ x in 𝓝[≠] a, DifferentiableAt ℝ f x)
    (hdg : ∀ᶠ x in 𝓝[≠] a, DifferentiableAt ℝ g x)
    (hg'0 : ∀ᶠ x in 𝓝[≠] a, 0 < deriv g x)
    (hfa : Tendsto f (𝓝[≠] a) (𝓝 0))
    (hga : Tendsto g (𝓝[≠] a) (𝓝 0))
    (hineq : ∀ᶠ x in 𝓝[≠] a, deriv f x ≤ deriv g x) :
    ∀ᶠ x in 𝓝[≠] a, f x ≤ g x := by
  sorry

lemma deriv.lhopital_zero_nhdsNE_nonneg
    {a : ℝ} {f g : ℝ → ℝ}
    (hdf : ∀ᶠ x in 𝓝[≠] a, DifferentiableAt ℝ f x)
    (hdg : ∀ᶠ x in 𝓝[≠] a, DifferentiableAt ℝ g x)
    (hg'0 : ∀ᶠ x in 𝓝[≠] a, 0 < deriv g x)
    (hfa : Tendsto f (𝓝[≠] a) (𝓝 0))
    (hga : Tendsto g (𝓝[≠] a) (𝓝 0))
    (hdiv_nonneg : ∀ᶠ x in 𝓝[≠] a, 0 ≤ deriv f x / deriv g x) :
    ∀ᶠ x in 𝓝[≠] a, 0 ≤ f x / g x := by
  sorry

lemma deriv.lhopital_zero_nhdsNE_pos
    {a : ℝ} {f g : ℝ → ℝ}
    (hdf : ∀ᶠ x in 𝓝[≠] a, DifferentiableAt ℝ f x)
    (hdg : ∀ᶠ x in 𝓝[≠] a, DifferentiableAt ℝ g x)
    (hg'0 : ∀ᶠ x in 𝓝[≠] a, 0 < deriv g x)
    (hfa : Tendsto f (𝓝[≠] a) (𝓝 0))
    (hga : Tendsto g (𝓝[≠] a) (𝓝 0))
    (hdiv_pos : ∀ᶠ x in 𝓝[≠] a, 0 < deriv f x / deriv g x) :
    ∀ᶠ x in 𝓝[≠] a, 0 < f x / g x := by
  sorry

lemma deriv.lhopital_zero_atTop_le
    {f g : ℝ → ℝ}
    (hdf : ∀ᶠ x in atTop, DifferentiableAt ℝ f x)
    (hdg : ∀ᶠ x in atTop, DifferentiableAt ℝ g x)
    (hg'0 : ∀ᶠ x in atTop, 0 < deriv g x)
    (hftop : Tendsto f atTop (𝓝 0))
    (hgtop : Tendsto g atTop (𝓝 0))
    (hineq : ∀ᶠ x in atTop, deriv f x ≤ deriv g x) :
    ∀ᶠ x in atTop, f x ≤ g x := by
  sorry

/-
  Misc calculus / filter lemmas useful around L'Hôpital environments.
-/

lemma nhdsWithin_Ioo_neBot {a b x : ℝ} (hx : x ∈ Ioo a b) :
    (𝓝[Set.Ioo a b] x).NeBot := by
  sorry

lemma nhdsWithin_Ioi_neBot {a x : ℝ} (hx : x ∈ Ioi a) :
    (𝓝[Set.Ioi a] x).NeBot := by
  sorry

lemma nhdsWithin_Iio_neBot {a x : ℝ} (hx : x ∈ Iio a) :
    (𝓝[Set.Iio a] x).NeBot := by
  sorry

lemma HasDerivAt.tendsto_slope_div
    {f : ℝ → ℝ} {f' : ℝ} {a : ℝ}
    (hf : HasDerivAt f f' a) :
    Tendsto (fun x => (f x - f a) / (x - a)) (𝓝[≠] a) (𝓝 f') := by
  sorry

lemma HasDerivAt.tendsto_slope_mul
    {f : ℝ → ℝ} {f' : ℝ} {a : ℝ}
    (hf : HasDerivAt f f' a) :
    Tendsto (fun x => (f x - f a) * (x - a)⁻¹) (𝓝[≠] a) (𝓝 f') := by
  sorry

lemma HasDerivAt.tendsto_inv_slope
    {f : ℝ → ℝ} {f' : ℝ} {a : ℝ}
    (hf : HasDerivAt f f' a) (h' : f' ≠ 0) :
    Tendsto (fun x => (x - a) / (f x - f a)) (𝓝[≠] a) (𝓝 (1 / f')) := by
  sorry

lemma HasDerivAt.tendsto_ratio_sub
    {f g : ℝ → ℝ} {f' g' : ℝ} {a : ℝ}
    (hf : HasDerivAt f f' a)
    (hg : HasDerivAt g g' a)
    (hg0 : g' ≠ 0) :
    Tendsto (fun x => (f x - f a) / (g x - g a)) (𝓝[≠] a) (𝓝 (f' / g')) := by
  sorry

lemma HasDerivAt.comp_tendsto_nhdsWithin
    {f g : ℝ → ℝ} {f' : ℝ} {a : ℝ} {s : Set ℝ}
    (hg : Tendsto g (𝓝[≠] a) (𝓝 a))
    (hf : HasDerivAt f f' a) :
    Tendsto (fun x => (f (g x) - f (g a)) / (g x - g a)) (𝓝[≠] a) (𝓝 f') := by
  sorry

lemma deriv_tendsto_slope_nhds
    {f : ℝ → ℝ} {a : ℝ}
    (hdf : ∀ᶠ x in 𝓝 a, DifferentiableAt ℝ f x) :
    Tendsto (fun x => (f x - f a) / (x - a)) (𝓝[≠] a) (𝓝 (deriv f a)) := by
  sorry

lemma deriv_tendsto_slope_nhdsWithin_Icc
    {f : ℝ → ℝ} {a b : ℝ}
    (hab : a < b)
    (hdf : DifferentiableOn ℝ f (Icc a b)) :
    Tendsto (fun x => (f x - f a) / (x - a)) (𝓝[>] a) (𝓝 (deriv f a)) := by
  sorry

lemma deriv_tendsto_slope_atRight
    {f : ℝ → ℝ} {a : ℝ}
    (hdf : ∀ᶠ x in 𝓝[>] a, DifferentiableAt ℝ f x)
    (hcont : ContinuousWithinAt f (Ici a) a) :
    Tendsto (fun x => (f x - f a) / (x - a)) (𝓝[>] a) (𝓝 (deriv f a)) := by
  sorry

/-
  Lemmas on behavior of inverse functions, useful for composing with L'Hôpital.
-/

lemma HasDerivAt.inv_fun_tendsto
    {f : ℝ → ℝ} {f' : ℝ} {a : ℝ}
    (hf : HasDerivAt f f' a)
    (hmono : StrictMono f)
    (hcont : ContinuousAt f a)
    (h0 : f' ≠ 0) :
    ∃ g, (HasDerivAt g (1 / f') (f a)) ∧
      Tendsto g (𝓝 (f a)) (𝓝 a) := by
  sorry

lemma HasDerivAt.inv_fun_lhopital
    {f g : ℝ → ℝ} {a : ℝ}
    (hf : StrictMono f)
    (hdf : DifferentiableAt ℝ f a)
    (hg : DifferentiableAt ℝ g (f a))
    (h0 : deriv f a ≠ 0) :
    Tendsto (fun x => (g x - g (f a)) / (x - f a)) (𝓝[≠] (f a)) (𝓝 (deriv (g ∘ f) a / deriv f a)) := by
  sorry

/-
  Some auxiliary topology / filter lemmas that might be missing.
-/

lemma nhdsWithin_Icc_eq_nhdsWithin_Ioi_of_lt
    {a b x : ℝ} (hax : a < x) (hxb : x ≤ b) :
    𝓝[Set.Icc a b] x = 𝓝[Set.Ioi a] x := by
  sorry

lemma nhdsWithin_Icc_eq_nhdsWithin_Iio_of_lt
    {a b x : ℝ} (hxa : x ≤ a) (hbx : x < b) :
    𝓝[Set.Icc a b] x = 𝓝[Set.Iio b] x := by
  sorry

lemma nhdsWithin_Icc_eq_nhdsWithin_Ioo_of_mem
    {a b x : ℝ} (hx : x ∈ Ioo a b) :
    𝓝[Set.Icc a b] x = 𝓝[Set.Ioo a b] x := by
  sorry

lemma Tendsto.comp_nhdsWithin_nhdsWithin
    {α β γ : Type _} [TopologicalSpace α] [TopologicalSpace β] [TopologicalSpace γ]
    {s : Set α} {t : Set β} {a : α} {b : β}
    {f : α → β} {g : β → γ} {l : Filter γ}
    (hf : Tendsto f (𝓝[s] a) (𝓝[t] b))
    (hg : Tendsto g (𝓝[t] b) l) :
    Tendsto (fun x => g (f x)) (𝓝[s] a) l := by
  sorry

lemma Tendsto.comp_nhdsWithin_nhdsWithin' 
    {α β γ : Type _} [TopologicalSpace α] [TopologicalSpace β] [TopologicalSpace γ]
    {s : Set α} {t : Set β} {a : α} {b : β}
    {f : α → β} {g : β → γ} {l : Filter γ}
    (hf : Tendsto f (𝓝 a) (𝓝[t] b))
    (hg : Tendsto g (𝓝[t] b) l) :
    Tendsto (fun x => g (f x)) (𝓝 a) l := by
  sorry

lemma HasDerivAt.eventually_ne_of_local_injective
    {f : ℝ → ℝ} {f' : ℝ} {a : ℝ}
    (hf : HasDerivAt f f' a)
    (h0 : f' ≠ 0) :
    ∀ᶠ x in 𝓝 a, f x ≠ f a := by
  sorry

lemma deriv_strictMono_of_pos
    {f : ℝ → ℝ}
    (hdf : ∀ x, DifferentiableAt ℝ f x)
    (hpos : ∀ᶠ x in atTop, 0 < deriv f x) :
    ∀ᶠ x in atTop, StrictMonoOn f (Ioi x) := by
  sorry

lemma deriv_strictAnti_of_neg
    {f : ℝ → ℝ}
    (hdf : ∀ x, DifferentiableAt ℝ f x)
    (hneg : ∀ᶠ x in atTop, deriv f x < 0) :
    ∀ᶠ x in atTop, StrictAntiOn f (Ioi x) := by
  sorry

/-
  Some inequalities and norm control lemmas interfacing with derivatives and ratios.
-/

lemma deriv_ratio_bound
    {f g : ℝ → ℝ} {a : ℝ}
    (hdf : DifferentiableAt ℝ f a)
    (hdg : DifferentiableAt ℝ g a)
    (hg0 : deriv g a ≠ 0) :
    ∀ᶠ x in 𝓝 a,
      ‖f x / g x - f a / g a‖ ≤
        C * ‖x - a‖ := by
  classical
  obtain ⟨C, hC⟩ : ∃ C : ℝ, True := ⟨1, trivial⟩
  clear hC
  sorry

lemma HasDerivAt.local_lipschitz_ratio
    {f g : ℝ → ℝ} {f' g' : ℝ} {a : ℝ}
    (hf : HasDerivAt f f' a)
    (hg : HasDerivAt g g' a)
    (hg0 : g' ≠ 0)
    (hg_ne : g a ≠ 0) :
    ∃ C ε > (0 : ℝ), ∀ x, |x - a| < ε →
      ‖f x / g x - f a / g a‖ ≤ C * |x - a| := by
  sorry

lemma deriv.tendsto_ratio_sub_const
    {f g : ℝ → ℝ} {a : ℝ}
    (hdf : ∀ᶠ x in 𝓝 a, DifferentiableAt ℝ f x)
    (hdg : ∀ᶠ x in 𝓝 a, DifferentiableAt ℝ g x)
    (hg0 : deriv g a ≠ 0) :
    Tendsto (fun x => (f x - (deriv f a / deriv g a) * g x) / g x) (𝓝[≠] a) (𝓝 0) := by
  sorry

lemma deriv.tendsto_ratio_sub_limit
    {f g : ℝ → ℝ} {a L : ℝ}
    (hdf : ∀ᶠ x in 𝓝 a, DifferentiableAt ℝ f x)
    (hdg : ∀ᶠ x in 𝓝 a, DifferentiableAt ℝ g x)
    (hg0 : deriv g a ≠ 0)
    (hL : L = deriv f a / deriv g a) :
    Tendsto (fun x => f x / g x - L) (𝓝[≠] a) (𝓝 0) := by
  sorry

lemma HasDerivAt.lhopital_norm_control
    {f g f' g' : ℝ → ℝ} {a : ℝ}
    (hff : ∀ᶠ x in 𝓝[≠] a, HasDerivAt f (f' x) x)
    (hgg : ∀ᶠ x in 𝓝[≠] a, HasDerivAt g (g' x) x)
    (hg0 : ∀ᶠ x in 𝓝[≠] a, g' x ≠ 0)
    (hfa : Tendsto f (𝓝[≠] a) (𝓝 0))
    (hga : Tendsto g (𝓝[≠] a) (𝓝 0))
    (hdiv : Tendsto (fun x => f' x / g' x) (𝓝[≠] a) (𝓝 0)) :
    Tendsto (fun x => (‖f x‖ + ‖g x‖) * ‖f x / g x‖) (𝓝[≠] a) (𝓝 0) := by
  sorry

/-
  A few lemmas about converting between different `nhdsWithin` flavors used in the file.
-/

lemma nhdsWithin_Ioo_eq_nhdsWithin_Ioc
    {a b x : ℝ} (hx : x ∈ Ioo a b) :
    𝓝[Set.Ioo a b] x = 𝓝[Set.Ioc a b] x := by
  sorry

lemma nhdsWithin_Ioo_eq_nhdsWithin_Ico
    {a b x : ℝ} (hx : x ∈ Ioo a b) :
    𝓝[Set.Ioo a b] x = 𝓝[Set.Ico a b] x := by
  sorry

lemma nhdsWithin_Ioc_eq_nhdsWithin_Icc_of_mem
    {a b x : ℝ} (hx : x ∈ Ioc a b) (hx' : x ≠ a) :
    𝓝[Set.Ioc a b] x = 𝓝[Set.Icc a b] x := by
  sorry

lemma nhdsWithin_Ico_eq_nhdsWithin_Icc_of_mem
    {a b x : ℝ} (hx : x ∈ Ico a b) (hx' : x ≠ b) :
    𝓝[Set.Ico a b] x = 𝓝[Set.Icc a b] x := by
  sorry

lemma nhdsWithin_Icc_eq_nhdsWithin_interval
    {a b x : ℝ} (hx : x ∈ Icc a b) :
    𝓝[Set.Icc a b] x = 𝓝[Set.uIcc a b] x := by
  sorry

/-
  A few measure-theoretic lemmas about derivatives and ratios, for use with L'Hôpital.
-/

lemma ae_hasDerivAt_of_lhopital
    {f g f' g' : ℝ → ℝ} {μ : Measure ℝ}
    (hf : ∀ᵐ x ∂μ, HasDerivAt f (f' x) x)
    (hg : ∀ᵐ x ∂μ, HasDerivAt g (g' x) x)
    (hg0 : ∀ᵐ x ∂μ, g' x ≠ 0) :
    ∀ᵐ x ∂μ, HasDerivAt (fun y => f y / g y) (fun y => (f' y * g y - f y * g' y) / (g y)^2) x := by
  sorry

lemma integrable_ratio_of_integrable_deriv
    {f g f' g' : ℝ → ℝ} {μ : Measure ℝ}
    (hf : ∀ᵐ x ∂μ, HasDerivAt f (f' x) x)
    (hg : ∀ᵐ x ∂μ, HasDerivAt g (g' x) x)
    (hg0 : ∀ᵐ x ∂μ, g x ≠ 0)
    (hint : Integrable f' μ)
    (hintg : Integrable g' μ) :
    Integrable (fun x => f x / g x) μ := by
  sorry

lemma integrable_ratio_of_lhopital_zero
    {f g f' g' : ℝ → ℝ} {μ : Measure ℝ}
    (hf : ∀ᵐ x ∂μ, HasDerivAt f (f' x) x)
    (hg : ∀ᵐ x ∂μ, HasDerivAt g (g' x) x)
    (hg0 : ∀ᵐ x ∂μ, g x ≠ 0)
    (hdiv : Integrable (fun x => f' x / g' x) μ)
    (hfa : ∀ᵐ x ∂μ, f x = 0 → g x = 0) :
    Integrable (fun x => f x / g x) μ := by
  sorry

/-
  Some lemmas combining L'Hôpital with power/exponential/logarithm functions.
-/

lemma deriv_lhopital_pow
    {f g : ℝ → ℝ} {a : ℝ} {n : ℕ}
    (hdf : ∀ᶠ x in 𝓝[≠] a, DifferentiableAt ℝ f x)
    (hdg : ∀ᶠ x in 𝓝[≠] a, DifferentiableAt ℝ g x)
    (hg0 : ∀ᶠ x in 𝓝[≠] a, deriv g x ≠ 0)
    (hf0 : Tendsto f (𝓝[≠] a) (𝓝 0))
    (hg0' : Tendsto g (𝓝[≠] a) (𝓝 0))
    (hdiv : Tendsto (fun x => deriv f x / deriv g x) (𝓝[≠] a) (𝓝 0)) :
    Tendsto (fun x => (f x)^(n+1) / (g x)^(n+1)) (𝓝[≠] a) (𝓝 0) := by
  sorry

lemma deriv_lhopital_exp
    {f g : ℝ → ℝ} {a : ℝ}
    (hdf : ∀ᶠ x in 𝓝[≠] a, DifferentiableAt ℝ f x)
    (hdg : ∀ᶠ x in 𝓝[≠] a, DifferentiableAt ℝ g x)
    (hg0 : ∀ᶠ x in 𝓝[≠] a, deriv g x ≠ 0)
    (hf0 : Tendsto f (𝓝[≠] a) (𝓝 0))
    (hg0' : Tendsto g (𝓝[≠] a) (𝓝 0))
    (hdiv : Tendsto (fun x => deriv f x / deriv g x) (𝓝[≠] a) (𝓝 1)) :
    Tendsto (fun x => Real.exp (f x) / Real.exp (g x)) (𝓝[≠] a) (𝓝 1) := by
  sorry

lemma deriv_lhopital_log
    {f g : ℝ → ℝ} {a : ℝ}
    (hdf : ∀ᶠ x in 𝓝[≠] a, DifferentiableAt ℝ f x)
    (hdg : ∀ᶠ x in 𝓝[≠] a, DifferentiableAt ℝ g x)
    (hposf : ∀ᶠ x in 𝓝[≠] a, 0 < f x)
    (hposg : ∀ᶠ x in 𝓝[≠] a, 0 < g x)
    (hg0 : ∀ᶠ x in 𝓝[≠] a, deriv g x ≠ 0)
    (hfa : Tendsto f (𝓝[≠] a) (𝓝 1))
    (hga : Tendsto g (𝓝[≠] a) (𝓝 1))
    (hdiv : Tendsto (fun x => deriv f x / (f x * (deriv g x / g x))) (𝓝[≠] a) (𝓝 1)) :
    Tendsto (fun x => Real.log (f x) / Real.log (g x)) (𝓝[≠] a) (𝓝 1) := by
  sorry

/-
  A few lemmas about higher derivatives and repeated L'Hôpital applications.
-/

lemma iter_deriv_lhopital_zero_nhds
    {f g : ℝ → ℝ} {a : ℝ} {k : ℕ}
    (hderf : ∀ j ≤ k, ∀ᶠ x in 𝓝 a, DifferentiableAt ℝ ((Nat.iterate deriv j) f) x)
    (hderg : ∀ j ≤ k, ∀ᶠ x in 𝓝 a, DifferentiableAt ℝ ((Nat.iterate deriv j) g) x)
    (hg0 : ∀ᶠ x in 𝓝 a, (Nat.iterate deriv k g) x ≠ 0)
    (hfa : ∀ j < k, Tendsto ((Nat.iterate deriv j) f) (𝓝 a) (𝓝 0))
    (hga : ∀ j < k, Tendsto ((Nat.iterate deriv j) g) (𝓝 a) (𝓝 0)) :
    Tendsto (fun x => f x / g x)
      (𝓝[≠] a)
      (𝓝 ((Nat.iterate deriv k f) a / (Nat.iterate deriv k g) a)) := by
  sorry

lemma iter_deriv_lhopital_zero_atTop
    {f g : ℝ → ℝ} {k : ℕ}
    (hderf : ∀ j ≤ k, ∀ᶠ x in atTop, DifferentiableAt ℝ ((Nat.iterate deriv j) f) x)
    (hderg : ∀ j ≤ k, ∀ᶠ x in atTop, DifferentiableAt ℝ ((Nat.iterate deriv j) g) x)
    (hg0 : ∀ᶠ x in atTop, (Nat.iterate deriv k g) x ≠ 0)
    (hfa : ∀ j < k, Tendsto ((Nat.iterate deriv j) f) atTop (𝓝 0))
    (hga : ∀ j < k, Tendsto ((Nat.iterate deriv j) g) atTop (𝓝 0)) :
    Tendsto (fun x => f x / g x)
      atTop
      (𝓝 ((Nat.iterate deriv k f) 0 / (Nat.iterate deriv k g) 0)) := by
  sorry