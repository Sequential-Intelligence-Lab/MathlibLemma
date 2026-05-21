import Mathlib

noncomputable def fresh_finite_fintype_pi_fixed2'
    {ι : Type*} [Fintype ι] (α : ι → Type*)
    [∀ i, Fintype (α i)] : Fintype (∀ i, α i) := by
  classical
  infer_instance
