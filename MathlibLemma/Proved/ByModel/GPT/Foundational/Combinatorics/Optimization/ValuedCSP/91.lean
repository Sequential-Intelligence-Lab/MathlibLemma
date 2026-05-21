import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable {m : ℕ}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma FractionalOperation.tt_congr {ι : Type*}
    {ω : FractionalOperation D m} {x y : Fin m → ι → D}
    (h : ∀ i j, x i j = y i j) :
    FractionalOperation.tt ω x = FractionalOperation.tt ω y := by
  -- Upgrade pointwise equality to full function equality
  have hx : x = y := by
    funext i j
    exact h i j
  -- Rewrite using `hx` and finish by reflexivity
  simpa [hx]