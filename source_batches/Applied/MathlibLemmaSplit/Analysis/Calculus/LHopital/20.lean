import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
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
