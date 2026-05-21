import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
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
