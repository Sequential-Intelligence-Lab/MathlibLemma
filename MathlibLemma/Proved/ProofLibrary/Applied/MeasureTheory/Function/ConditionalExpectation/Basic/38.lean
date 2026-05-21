import Mathlib

open scoped MeasureTheory

variable {α E 𝕜 : Type _}

lemma condExp_add_ae_eq
    [MeasurableSpace α] (m m₀ : MeasurableSpace α) (μ : MeasureTheory.Measure α)
    [Add E]
    (condExp : (α → E) → (α → E))
    -- Additional hypothesis: condExp respects a.e.-equality w.r.t. μ
    (hcond : ∀ {f g : α → E}, f =ᵐ[μ] g → condExp f =ᵐ[μ] condExp g)
    {f₁ f₂ g₁ g₂ : α → E}
    (h₁ : f₁ =ᵐ[μ] g₁)
    (h₂ : f₂ =ᵐ[μ] g₂) :
    condExp (fun x => f₁ x + f₂ x)
      =ᵐ[μ] condExp (fun x => g₁ x + g₂ x) := by
  -- First, combine h₁ and h₂ to get a.e. equality of the sums.
  have hsum :
      (fun x => f₁ x + f₂ x)
        =ᵐ[μ] (fun x => g₁ x + g₂ x) :=
    h₁.add h₂
  -- Now apply the compatibility of condExp with a.e. equality.
  exact hcond hsum
