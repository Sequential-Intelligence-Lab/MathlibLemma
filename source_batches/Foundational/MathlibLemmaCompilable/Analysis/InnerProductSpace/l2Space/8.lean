import Mathlib

open scoped BigOperators
open scoped ComplexConjugate

variable {ι 𝕜 : Type*} [RCLike 𝕜]
variable {G : ι → Type*}
variable [∀ i, NormedAddCommGroup (G i)]
variable [∀ i, InnerProductSpace 𝕜 (G i)]
variable [Fintype ι]

open InnerProductSpace

-- `lp G 2` carries an `InnerProductSpace 𝕜` structure under these instances.
theorem lp.inner_eq_zero_iff
    (f g : lp G 2) :
    ⟪f, g⟫_𝕜 = (0 : 𝕜) ↔ ∑' i, ⟪f i, g i⟫_𝕜 = (0 : 𝕜) := by
  sorry